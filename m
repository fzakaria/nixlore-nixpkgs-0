From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: 0.10.2 -> 0.11.0
Date: Sat, 04 Oct 2025 19:34:39 +0000
Message-ID: <448598.c3368495635@nixpkgs.nixlore.dev>
In-Reply-To: <448598@nixpkgs.nixlore.dev>
References: <448598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448598#issuecomment-3368495635
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CPU build is failing with:
```
/build/source/csrc/cpu/dnnl_helper.cpp:4:10: fatal error: common/memory_desc.hpp: No such file or directory
    4 | #include "common/memory_desc.hpp"
      |          ^~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
```

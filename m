From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmolcas: fix Global Arrays CMake flag for MPI builds
Date: Tue, 15 Sep 2026 08:16:59 +0000
Message-ID: <563354.r5207370290@nixpkgs.nixlore.dev>
In-Reply-To: <563354@nixpkgs.nixlore.dev>
References: <563354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563354#pullrequestreview-5207370290
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

That does not build with `enableMpi = true`:
```
       > CMake Error at build/External/qcmaquis/CMakeLists.txt:57 (message):
       >   Could not find GA include path
```

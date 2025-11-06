From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arc_unpacker: fix aarch64 build
Date: Thu, 06 Nov 2025 01:50:33 +0000
Message-ID: <458984.c3494439976@nixpkgs.nixlore.dev>
In-Reply-To: <458984@nixpkgs.nixlore.dev>
References: <458984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458984#issuecomment-3494439976
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `aarch64-linux`, I'm getting a failure due to:

```
/nix/store/z6c8n7gxx2i57zvmri96j4zgxb8v4v1f-gcc-14.3.0/include/c++/14.3.0/bits/stl_algobase.h:2124:22: error: no match for 'operator-' (operand types are 'au::algo::Range::Iterator' and 'au::algo::Range::Iterator')
 2124 |       switch (__last - __first)
      |               ~~~~~~~^~~~~~~~~

```

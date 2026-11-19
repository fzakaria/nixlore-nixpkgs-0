From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.emsutil: 0.8.3-unstable-2026-08-03 -> 1.1.6-unstable-2026-11-18
Date: Thu, 19 Nov 2026 08:03:36 +0000
Message-ID: <590213.c7003357622@nixpkgs.nixlore.dev>
In-Reply-To: <590213@nixpkgs.nixlore.dev>
References: <590213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590213#issuecomment-7003357622
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `x86_64-linux`
> ❌ 2 packages failed to build:
>
>     * python313Packages.emerge
>     * python314Packages.emerge
```
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for emerge-2.8.9-py3-none-any.whl
       >   - emsutil<0.9.0,>=0.8.3 not satisfied by version 1.1.6
       For full logs, run:
         nix log /nix/store/84ck7bkijiisg4favfhradm7rck44ab1-python3.14-emerge-2.8.9.drv
```
We can either try relaxing `emsutil`, or wait for https://github.com/NixOS/nixpkgs/pull/589464.

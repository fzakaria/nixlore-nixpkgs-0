From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Mon, 15 Dec 2025 02:44:38 +0000
Message-ID: <469378.c3652665383@nixpkgs.nixlore.dev>
In-Reply-To: <469378@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#issuecomment-3652665383
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build on my computer and it fails, maybe I'm not running this correctly?

```
nixpkgs on  lunnova/rocm-7-inplace 
❯ gh pr checkout 469378
From github.com:NixOS/nixpkgs
 * branch                      refs/pull/469378/head -> FETCH_HEAD
Already up to date.

nixpkgs on  lunnova/rocm-7-inplace took 2s 
❯ nix-build -A rocmPackages
error:
       … while evaluating the attribute 'clang-ocl'
         at /home/redhawk/code/nixpkgs/pkgs/development/rocm-modules/default.nix:286:7:
          285|
          286|       clang-ocl = throw ''
             |       ^
          287|         'clang-ocl' has been deprecated upstream. Use ROCm's clang directly.

       … while calling the 'throw' builtin
         at /home/redhawk/code/nixpkgs/pkgs/development/rocm-modules/default.nix:286:19:
          285|
          286|       clang-ocl = throw ''
             |                   ^
          287|         'clang-ocl' has been deprecated upstream. Use ROCm's clang directly.

       error: 'clang-ocl' has been deprecated upstream. Use ROCm's clang directly.


```

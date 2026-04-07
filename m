From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutterPackages: refactor
Date: Tue, 07 Apr 2026 04:43:04 +0000
Message-ID: <500309.c4196502098@nixpkgs.nixlore.dev>
In-Reply-To: <500309@nixpkgs.nixlore.dev>
References: <500309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500309#issuecomment-4196502098
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Causing evaluation warning.
```
       … while calling the 'warn' builtin
         at /nix/store/p6wpjha9pp27qmn9f8jpjj20kxspmryf-source/pkgs/development/compilers/flutter/host-artifacts.nix:62:19:
           61|       {
           62|         path = "${hostPlatform.parsed.kernel.name}-${
             |                   ^
           63|           if hostPlatform.isWindows then "x64" else hostConstants.alt-arch
```

From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cockpit-zfs: use Python from cockpit, drop firewalld dependency
Date: Wed, 04 Feb 2026 10:29:48 +0000
Message-ID: <486802.c3846606113@nixpkgs.nixlore.dev>
In-Reply-To: <486802@nixpkgs.nixlore.dev>
References: <486802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486802#issuecomment-3846606113
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you on latest nixos-unstable ?
I still have : 
```
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixos-system-jonquille-26.05.20260203.e6eae2e-patched'
         whose name attribute is located at /nix/store/xam4rfi6jmbiq3b3f9as60chifvvs6r9-nixpkgs-20260203.e6eae2e-patched/pkgs/stdenv/generic/make-derivation.nix:536:13

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-jonquille-26.05.20260203.e6eae2e-patched'
         at /nix/store/xam4rfi6jmbiq3b3f9as60chifvvs6r9-nixpkgs-20260203.e6eae2e-patched/nixos/modules/system/activation/top-level.nix:64:7:
           63|       passAsFile = [ "extraDependencies" ];
           64|       buildCommand = systemBuilder;
             |       ^
           65|

       … while evaluating the option `environment.etc."cockpit/bin".source':

       … while evaluating definitions from `/nix/store/xam4rfi6jmbiq3b3f9as60chifvvs6r9-nixpkgs-20260203.e6eae2e-patched/nixos/modules/services/monitoring/cockpit.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cython-0.29.37.1 not supported for interpreter python3.13
```

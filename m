From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cuda_compat: failed to build after nixpkgs update
Date: Fri, 07 Nov 2025 10:26:47 +0000
Message-ID: <458799.c3501723950@nixpkgs.nixlore.dev>
In-Reply-To: <458799@nixpkgs.nixlore.dev>
References: <458799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458799#issuecomment-3501723950
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
~/.config/nixos
❯  nix repl
Lix 2.93.3
Type :? for help.
nix-repl> :lf .#                                                                
Added 23 variables.

nix-repl> :p nixosConfigurations.Nix.pkgs.cudaPackages.backendStdenv.hostRedistSystem
linux-x86_64

nix-repl> :p legacyPackages.x86_64-linux.cudaPackages.backendStdenv.hostRedistSystem
linux-x86_64
```

From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: GMP_jll fails to load on aarch64-darwin, fails to find libgmp
Date: Sat, 29 Aug 2026 15:20:48 +0000
Message-ID: <557722.c5463215679@nixpkgs.nixlore.dev>
In-Reply-To: <557722@nixpkgs.nixlore.dev>
References: <557722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557722#issuecomment-5463215679
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work okay on NixOS

```
➜  ~ nix run nixpkgs#julia -- --project=@temp --startup-file=no -e 'using Pkg; Pkg.add("GMP_jll"); using GMP_jll'


   Resolving package versions...
    Updating `/tmp/jl_vTkFUo/Project.toml`
  [781609d7] + GMP_jll v6.3.0+2
    Updating `/tmp/jl_vTkFUo/Manifest.toml`
  [56f22d72] + Artifacts v1.11.0
  [8f399da3] + Libdl v1.11.0
  [781609d7] + GMP_jll v6.3.0+2
```

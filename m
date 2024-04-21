From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: arrayfire with CUDA support
Date: Sun, 21 Apr 2024 07:31:44 +0000
Message-ID: <288621.c2067941232@nixpkgs.nixlore.dev>
In-Reply-To: <288621@nixpkgs.nixlore.dev>
References: <288621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288621#issuecomment-2067941232
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Present on today's HEAD, 29e4c2ef170e66021e31b3612cc4516c1abf940a:

```
NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_INSECURE=1 nix build --impure --expr 'with builtins.getFlake "nixpkgs/29e4c2ef170e66021e31b3612cc4516c1abf940a"; with legacyPackages.x86_64-linux; arrayfire.override { cudaSupport = true; }'
```

Related: https://github.com/NixOS/nixpkgs/issues/305686.

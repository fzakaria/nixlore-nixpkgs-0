From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linear: no bin/ launcher, `nix run nixpkgs#linear` fails on darwin
Date: Fri, 07 Aug 2026 11:58:36 +0000
Message-ID: <549164.c5216779970@nixpkgs.nixlore.dev>
In-Reply-To: <549164@nixpkgs.nixlore.dev>
References: <549164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549164#issuecomment-5216779970
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a saner shell this looks like

```sh
open $(NIXPKGS_ALLOW_UNFREE=1 nix build --impure --print-out-paths --no-link nixpkgs#linear)/Applications/Linear.app
```

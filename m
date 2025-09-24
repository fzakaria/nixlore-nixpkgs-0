From: "notjiatan" <notjiatan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kclock: outdated: stuck on Qt5 though Qt6 package exists
Date: Wed, 24 Sep 2025 20:34:14 +0000
Message-ID: <443182.c3330622435@nixpkgs.nixlore.dev>
In-Reply-To: <443182@nixpkgs.nixlore.dev>
References: <443182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443182#issuecomment-3330622435
X-GitHub-Login: notjiatan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000 @ttuegel 
Hey guys, thank you for maintaing this package & option
The [programs.kclock.enable](https://search.nixos.org/options?channel=unstable&query=kclock) option is broken, I would appreciate if it could be fixed
```fish
 
┃        error: attribute 'kclock' missing
┃        at /nix/store/yw0wijix50n0y2ii15sk8kvnwgalpq6f-source/nixos/modules/programs/kclock.nix:9:15:
┃             8|   cfg = config.programs.kclock;
┃             9|   kclockPkg = pkgs.libsForQt5.kclock;
┃              |               ^
┃            10| in
┣━━━                                                            

```
I get this error when enabling the option

_FYI, your meant to notify the maintainers_

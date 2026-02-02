From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune, opaline: remove top-level inherit, modernize
Date: Mon, 02 Feb 2026 13:21:42 +0000
Message-ID: <485689.rc2754307353@nixpkgs.nixlore.dev>
In-Reply-To: <485689.rc2752745547@nixpkgs.nixlore.dev>
References: <485689@nixpkgs.nixlore.dev> <485689.rc2752745547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485689#discussion_r2754307353
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1953,8 +1953,6 @@ with pkgs;
>  
>    online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;
>  
> -  opaline = callPackage ../by-name/op/opaline/package.nix { inherit ocamlPackages; };

Fixed build for pkgsStatic
```
❯ nom-build -A pkgsStatic.opaline
Finished at 15:21:15 after 1s
/nix/store/4pr8sl2g6591z2rr9pdnir0vrqf16ik4-opaline-static-x86_64-unknown-linux-musl-0.3.3
```

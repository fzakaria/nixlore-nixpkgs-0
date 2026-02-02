From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune, opaline: remove top-level inherit, modernize
Date: Mon, 02 Feb 2026 15:35:02 +0000
Message-ID: <485689.rc2754950031@nixpkgs.nixlore.dev>
In-Reply-To: <485689.rc2752745547@nixpkgs.nixlore.dev>
References: <485689@nixpkgs.nixlore.dev> <485689.rc2752745547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485689#discussion_r2754950031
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

fixed dune too
```nix
❯ nom-build -A pkgsStatic.dune_2 -A pkgsStatic.dune_3
Finished at 17:34:42 after 2s
/nix/store/bbpmb2fxa0gvj4vqii0ffy6fcg7rgdn3-dune-static-x86_64-unknown-linux-musl-2.9.3
/nix/store/74dc35avgf40kqz1jqapp1kqlsaxhpvr-dune-static-x86_64-unknown-linux-musl-3.20.2
```

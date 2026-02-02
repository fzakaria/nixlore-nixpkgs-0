From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune, opaline: remove top-level inherit, modernize
Date: Mon, 02 Feb 2026 13:40:05 +0000
Message-ID: <485689.rc2754389150@nixpkgs.nixlore.dev>
In-Reply-To: <485689.rc2752745547@nixpkgs.nixlore.dev>
References: <485689@nixpkgs.nixlore.dev> <485689.rc2752745547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485689#discussion_r2754389150
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1953,8 +1953,6 @@ with pkgs;
>  
>    online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;
>  
> -  opaline = callPackage ../by-name/op/opaline/package.nix { inherit ocamlPackages; };

Thanks. You may want to do similar changes to the `dune` package. I guess it makes sense to have both changes in a single PR.

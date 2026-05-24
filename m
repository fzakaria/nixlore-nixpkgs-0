From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.abjad: drop
Date: Sun, 24 May 2026 18:12:45 +0000
Message-ID: <523703.rc3295098403@nixpkgs.nixlore.dev>
In-Reply-To: <523703.patch.b98756dd8191@nixpkgs.nixlore.dev>
References: <523703@nixpkgs.nixlore.dev> <523703.patch.b98756dd8191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523703#discussion_r3295098403
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -75,6 +75,8 @@ mapAliases {
>    fetchPypi = super.pkgs.fetchPypi; # added 2023-05-25, too many usages
>  
>    # keep-sorted start case=no numeric=yes
> +  abjad = throw "'abjad' was removed due to lack of maintenance"; # Added 2026-03-24
> +

```suggestion
```

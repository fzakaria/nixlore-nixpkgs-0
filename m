From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove bower
Date: Wed, 17 Sep 2025 00:28:34 +0000
Message-ID: <443594.rc2353927685@nixpkgs.nixlore.dev>
In-Reply-To: <443594.patch.a71bf6cd30a7@nixpkgs.nixlore.dev>
References: <443594@nixpkgs.nixlore.dev> <443594.patch.a71bf6cd30a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443594#discussion_r2353927685
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -63,6 +63,7 @@ mapAliases {
>    inherit (pkgs) bash-language-server; # added 2024-06-07
>    bibtex-tidy = pkgs.bibtex-tidy; # added 2023-07-30
>    bitwarden-cli = pkgs.bitwarden-cli; # added 2023-07-25
> +  bower = throw "bower has been removed as it was unused in nixpkgs"; # added 2025-09-17

```suggestion
  bower = throw "bower was removed because it was deprecated"; # added 2025-09-17
```

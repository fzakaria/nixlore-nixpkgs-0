From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeexport,{pidginPackages.,}pidgin-skypeweb: drop
Date: Wed, 17 Sep 2025 01:41:20 +0000
Message-ID: <443197.rc2354005954@nixpkgs.nixlore.dev>
In-Reply-To: <443197.patch.63e70694affd@nixpkgs.nixlore.dev>
References: <443197@nixpkgs.nixlore.dev> <443197.patch.63e70694affd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443197#discussion_r2354005954
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2261,6 +2262,7 @@ mapAliases {
>    sheesy-cli = throw "'sheesy-cli' has been removed due to lack of upstream maintenance"; # Added 2025-01-26
>    shout = nodePackages.shout; # Added unknown; moved 2024-10-19
>    sky = throw "'sky' has been removed because its upstream website disappeared"; # Added 2024-07-21
> +  skypeexport = throw "Skype has been shut down in May 2025"; # Added 2025-09-15

```suggestion
  skypeexport = throw "'skypeexport' has been removed since Skype has been shut down in May 2025"; # Added 2025-09-15
```

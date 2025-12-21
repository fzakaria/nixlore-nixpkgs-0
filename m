From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breads-ad: drop
Date: Sun, 21 Dec 2025 11:06:49 +0000
Message-ID: <472873.rc2637751409@nixpkgs.nixlore.dev>
In-Reply-To: <472873.patch.1bb44d5541c1@nixpkgs.nixlore.dev>
References: <472873@nixpkgs.nixlore.dev> <472873.patch.1bb44d5541c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472873#discussion_r2637751409
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -369,6 +369,7 @@ mapAliases {
>    botan2 = throw "botan2 has been removed as it is EOL"; # Added 2025-10-20
>    bower2nix = throw "bower2nix has been removed as bower was removed. It is recommended to migrate to yarn."; # Added 2025-09-17
>    brasero-original = throw "'brasero-original' has been renamed to/replaced by 'brasero-unwrapped'"; # Converted to throw 2025-10-27
> +  breads-ad = throw "'breads-ad' has been removed because its source is a 404"; # Converted to throw 2025-12-20

```suggestion
  breads-ad = throw "'breads-ad' has been removed because its source is a 404"; # Added 2025-12-20
```

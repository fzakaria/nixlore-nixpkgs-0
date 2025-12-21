From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] computecpp: drop
Date: Sun, 21 Dec 2025 11:11:00 +0000
Message-ID: <472758.rc2637753255@nixpkgs.nixlore.dev>
In-Reply-To: <472758.patch.4f2f7d9a67b0@nixpkgs.nixlore.dev>
References: <472758@nixpkgs.nixlore.dev> <472758.patch.4f2f7d9a67b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472758#discussion_r2637753255
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -455,6 +453,8 @@ mapAliases {
>    collada2gltf = throw "collada2gltf has been removed from Nixpkgs, as it has been unmaintained upstream for 5 years and does not build with supported GCC versions"; # Addd 2025-08-08
>    colloid-kde = throw "'colloid-kde' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
>    colorstorm = throw "'colorstorm' has been removed because it was unmaintained in nixpkgs and upstream was rewritten."; # Added 2025-06-15
> +  computecpp = throw "'computecpp' has been removed because its source has been pulled"; # Converted to throw 2025-12-20
> +  computecpp-unwrapped = throw "'computecpp-unwrapped' has been removed because its source has been pulled"; # Converted to throw 2025-12-20

```suggestion
  computecpp = throw "'computecpp' has been removed because its source has been pulled"; # Added 2025-12-20
  computecpp-unwrapped = throw "'computecpp-unwrapped' has been removed because its source has been pulled"; # Added 2025-12-20
```

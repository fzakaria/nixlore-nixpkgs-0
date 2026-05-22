From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unittest-data-provider: drop
Date: Fri, 22 May 2026 18:49:39 +0000
Message-ID: <522862.rc3290638904@nixpkgs.nixlore.dev>
In-Reply-To: <522862.patch.35441e44e9e0@nixpkgs.nixlore.dev>
References: <522862@nixpkgs.nixlore.dev> <522862.patch.35441e44e9e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522862#discussion_r3290638904
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -616,6 +616,7 @@ mapAliases {
>    ufoLib2 = throw "'ufoLib2' has been renamed to/replaced by 'ufolib2'"; # Converted to throw 2025-10-29
>    unicode-slugify = throw "'unicode-slugify' has been removed becaues it was broken and unmaintained. Consider using 'python-slugify' instead."; # added 2025-10-05
>    unifi = throw "'unifi' has been removed as upstream was archived in 2017"; # Added 2025-08-25
> +  unittest-data-providers = throw "'unittest-data-provider' has been removed as it was unused, unmaintained, and upstream suggests 'pytest parameterize' instead."; # Added 2026-05-22

```suggestion
  unittest-data-provider = throw "'unittest-data-provider' has been removed as it was unused, unmaintained, and upstream suggests 'pytest parameterize' instead."; # Added 2026-05-22
```

From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] premid: drop
Date: Sat, 04 Apr 2026 08:50:29 +0000
Message-ID: <506529.rc3035357300@nixpkgs.nixlore.dev>
In-Reply-To: <506529.patch.35b08426b162@nixpkgs.nixlore.dev>
References: <506529@nixpkgs.nixlore.dev> <506529.patch.35b08426b162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506529#discussion_r3035357300
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1643,6 +1643,7 @@ mapAliases {
>    powwow = throw "'powwow' has been removed, since it's unmaintained since 2021 and doesn't build with glibc 2.42"; # Added 2025-09-28
>    prboom-plus = throw "'prboom-plus' has been removed since it is unmaintained upstream."; # Added 2025-09-14
>    preload = throw "'preload' has been removed due to lack of usage and being broken since its introduction into nixpkgs"; # Added 2025-11-29
> +  premid = throw "'premid' has been removed, as it has been unmaintained upstream since July 2024. Consider using the browser extension instead."; # Added 2026-04-04

```suggestion
  premid = throw "'premid' has been removed, as it has been archived upstream since July 2024. Consider using the browser extension instead."; # Added 2026-04-04
```

Archived is a better wording, since software not having activity for a year is not the end of the world, and always a valid reason to drop something.

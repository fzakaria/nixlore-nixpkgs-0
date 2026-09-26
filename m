From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alac: drop
Date: Sat, 26 Sep 2026 16:24:04 +0000
Message-ID: <567178.rc4111972381@nixpkgs.nixlore.dev>
In-Reply-To: <567178.patch.f037615fca37@nixpkgs.nixlore.dev>
References: <567178@nixpkgs.nixlore.dev> <567178.patch.f037615fca37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567178#discussion_r4111972381
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -287,6 +287,7 @@ mapAliases {
>    akkoma-emoji = throw "'akkoma-emoji' has been renamed to/replaced by 'blobs_gg'"; # Converted to throw 2025-10-27
>    akkoma-frontends.admin-fe = throw "'akkoma-frontends.admin-fe' has been renamed to/replaced by 'akkoma-admin-fe'"; # Converted to throw 2025-10-27
>    akkoma-frontends.akkoma-fe = throw "'akkoma-frontends.akkoma-fe' has been renamed to/replaced by 'akkoma-fe'"; # Converted to throw 2025-10-27
> +  alac = throw "alac' has been removed, as it was unmaintained and containes several vulnerabilities"; # Added 2026-09-26

```suggestion
  alac = throw "'alac' has been removed, as it was unmaintained and contains several vulnerabilities"; # Added 2026-09-26
```

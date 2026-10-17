From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfmt: rename attribute to jfmt-rs
Date: Sat, 17 Oct 2026 19:48:02 +0000
Message-ID: <575288.rc4304223914@nixpkgs.nixlore.dev>
In-Reply-To: <575288.patch.e5cf1200de21@nixpkgs.nixlore.dev>
References: <575288@nixpkgs.nixlore.dev> <575288.patch.e5cf1200de21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575288#discussion_r4304223914
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1282,6 +1282,7 @@ mapAliases {
>    jesec-rtorrent = throw "'jesec-rtorrent' has been removed due to lack of maintenance upstream."; # Added 2025-11-20
>    jetty_11 = throw "'jetty_11' has been removed as it has reached end of life. Please migrate to 'jetty_12'."; # Added 2026-08-04
>    jextract-21 = throw "'jextract-21' has been removed due to lack of maintenance upstream. Please use 'jextract'"; # Added 2026-05-13
> +  jfmt = throw "'jfmt' has been renamed to 'jfmt-rs' to avoid ambiguity with other packages of the same name"; # Added 2026-10-17

```suggestion
  jfmt = warnAlias "'jfmt' has been renamed to 'jfmt-rs' to avoid ambiguity with other packages of the same name" jfmt-rs; # Added 2026-10-17
```
perhaps? up to you, but for a simple rename, a warning should be just fine and give folks a smoother migration.

From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ags, astal: drop
Date: Sat, 03 Oct 2026 17:25:22 +0000
Message-ID: <564635.rc4174118712@nixpkgs.nixlore.dev>
In-Reply-To: <564635.patch.0185ed5a7eb9@nixpkgs.nixlore.dev>
References: <564635@nixpkgs.nixlore.dev> <564635.patch.0185ed5a7eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564635#discussion_r4174118712
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2765,6 +2768,7 @@ mapAliases {
>    winhelpcgi = throw "'winhelpcgi' has been removed as it was unmaintained upstream and broken with GCC 14"; # Added 2025-06-14
>    wireshark-qt = warnAlias "'wireshark-qt' has been renamed to/replaced by 'wireshark'" wireshark; # Added 2026-01-23
>    wkhtmltopdf-bin = throw "'wkhtmltopdf-bin' has been renamed to/replaced by 'wkhtmltopdf'"; # Converted to throw 2025-10-27
> +  wl-vapi-gen = throw "'wl-vapi-gen' has been removed because its main and only consumer (astal) has been also removed"; # Added 2026-10-03

This package has 6 commits, and the last one was 6 months ago. I do not think it satisfies [package requirements](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package). I only added it because `astal` depended on it.

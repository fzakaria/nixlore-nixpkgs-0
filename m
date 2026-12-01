From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahk_x11: rename to ahk-x11
Date: Tue, 01 Dec 2026 06:27:41 +0000
Message-ID: <595191.rc4750145504@nixpkgs.nixlore.dev>
In-Reply-To: <595191.patch.f5e033c2a20d@nixpkgs.nixlore.dev>
References: <595191@nixpkgs.nixlore.dev> <595191.patch.f5e033c2a20d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595191#discussion_r4750145504
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -291,6 +291,7 @@ mapAliases {
>    agrep = throw "'agrep' has been removed due to lack of upstream maintenance. Consider using 'tre' or 'ugrep' instead."; # Added 2025-12-28
>    ags = throw "'ags' and 'astal' ecosystem is no longer packaged in nixpkgs, use upstream flake instead."; # Added 2026-09-18
>    ags_1 = throw "'ags' and 'astal' ecosystem is no longer packaged in nixpkgs, use upstream flake instead."; # Added 2026-09-18
> +  ahk_x11 = warnAlias "'ahk_x11' has been renamed to 'ahk-x11'" ahk-x11; # Added 2026-05-20

This rename can be made implicit for now

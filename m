From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gnomeExtensions: bump 2026-07-19
Date: Mon, 20 Jul 2026 13:05:09 +0000
Message-ID: <543561.rc3614472360@nixpkgs.nixlore.dev>
In-Reply-To: <543561.rc3611611733@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev> <543561.rc3611611733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561#discussion_r3614472360
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
> @@ -7,45 +7,67 @@
> [...]
>  
> -  "nepali-date@biplab" = "nepali-calendar";
> -  "nepali-calendar-gs-extension@subashghimire.info.np" = "nepali-calendar-2";
> +  "clipboard-history@Diyar1877" = "clipboard-history";
> +  "clipboard-history@alexsaveau.dev" = "clipboard-history-2";
> +
> +  "clipboard-line-cleaner@epiphanius.github.io" = "clipboard-line-cleaner";
> +  "clipboard-line-cleaner@example.com" = "clipboard-line-cleaner-2";

Hmm, `nix eval -f . gnomeExtensions.clipboard-line-cleaner.extensionUuid` returns `"clipboard-line-cleaner@example.com"` for me on `master`. Maybe the same author uploaded under a new ID? `clipboard-line-cleaner@example.com` is also the one that's present in `extensions.json` on `master`, `clipboard-line-cleaner@epiphanius.github.io` is not.

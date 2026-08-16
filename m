From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mango: 0.16.0 -> 0.16.1, swayfx-unwrapped: 0.5.3 -> 0.6, merge scenefx
Date: Sun, 16 Aug 2026 18:39:21 +0000
Message-ID: <552219.rc3792536858@nixpkgs.nixlore.dev>
In-Reply-To: <552219.patch.75eb41f95472@nixpkgs.nixlore.dev>
References: <552219@nixpkgs.nixlore.dev> <552219.patch.75eb41f95472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552219#discussion_r3792536858
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2186,6 +2181,8 @@ mapAliases {
>    sawfish = throw "'sawfish' has been removed as it depended on the deprecated GTK2 engine."; # Added 2026-08-03
>    scantailor = throw "'scantailor' has been renamed to/replaced by 'scantailor-advanced'"; # Converted to throw 2025-10-27
>    scaphandre = throw "'scaphandre' was broken with no upstream progress since February 2025"; # Added 2026-06-14
> +  scenefx_0_4 = throw "'scenefx_0_4' has been removed as no package depends on it anymore"; # Added 2026-08-14
> +  scenefx_0_5 = warnAlias "'scenefx_0_5' has been merged into 'scenefx'" scenefx; # Added 2026-08-14

"has been merged" is a rather ambiguous wording

also immediately jumping to a `warnAlias` is going to make @ bjornfor unhappy (see https://github.com/NixOS/nixpkgs/issues/493853)

From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdash: Remove
Date: Thu, 11 Jun 2026 09:02:20 +0000
Message-ID: <530643.rc3394611277@nixpkgs.nixlore.dev>
In-Reply-To: <530643.rc3394607722@nixpkgs.nixlore.dev>
References: <530643@nixpkgs.nixlore.dev> <530643.rc3394607722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530643#discussion_r3394611277
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1069,6 +1069,7 @@ mapAliases {
>    kbibtex = throw "'kbibtex' has been removed, as it is unmaintained upstream"; # Added 2025-08-30
>    kchmviewer = throw "'kchmviewer' has been removed as it was unmaintained upstream since 2022 and depended on qt5 webengine. Consider switching to 'uchmviewer', a fork of 'kchmviewer'."; # Added 2026-02-10
>    kcli = throw "kcli has been removed because it has been marked as broken since at least November 2024."; # Added 2025-09-28
> +  kdash = throw "'kdash' has been removed"; # Added 2026-06-11

Awesome, thanks!

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {phosh, phoc, phosh-mobile-settings}: 0.54.0 -> 0.59.0
Date: Sun, 22 Nov 2026 13:08:50 +0000
Message-ID: <572284.rc4658230173@nixpkgs.nixlore.dev>
In-Reply-To: <572284.patch.053da36408e3@nixpkgs.nixlore.dev>
References: <572284@nixpkgs.nixlore.dev> <572284.patch.053da36408e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572284#discussion_r4658230173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
> @@ -40,7 +44,7 @@ let
>      owner = "guidog";
>      repo = "libgnome-volume-control";
>      rev = "d2442f455844e5292cb4a74ffc66ecc8d7595a9f";
> -    hash = "sha256-10n441b7m/mvQRdrmEsxGxqjKUWzjGvnzJy256NZN5s=";
> +    hash = "sha256-4s9S6m/rcroR38FSnLeWKZhnym4KROfibgRCjpGMKpY=";
>      # Workaround for https://github.com/NixOS/nixpkgs/issues/485701

That issue has been resolved, can we omit forceFetchGit now?

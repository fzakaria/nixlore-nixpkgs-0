From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-screenshot: remove
Date: Mon, 07 Dec 2026 09:18:45 +0000
Message-ID: <473840.rc4823149102@nixpkgs.nixlore.dev>
In-Reply-To: <473840.patch.22d140995992@nixpkgs.nixlore.dev>
References: <473840@nixpkgs.nixlore.dev> <473840.patch.22d140995992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473840#discussion_r4823149102
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1163,6 +1163,7 @@ mapAliases {
>    gnome-pomodoro = focustimer; # Added 2026-05-24
>    gnome-recipes = throw "'gnome-recipes' has been removed due to lack of upstream maintenance and dependency on insecure libraries"; # Added 2025-09-06
>    gnome-resources = throw "'gnome-resources' has been renamed to/replaced by 'resources'"; # Converted to throw 2025-10-27
> +  gnome-screenshot = throw "'gnome-screenshot' has been removed in favor of native screeshot support of gnome-shell"; # Added 2025-12-24

nit: typo (screeshot)

also, maybe point cinnamon users to cinnamon-screenshot?

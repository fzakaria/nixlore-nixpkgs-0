From: "drafolin" <drafolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tonearm: 1.2.0 -> 1.4.0
Date: Mon, 09 Mar 2026 07:15:57 +0000
Message-ID: <496523.rc2903618756@nixpkgs.nixlore.dev>
In-Reply-To: <496523.rc2903606654@nixpkgs.nixlore.dev>
References: <496523@nixpkgs.nixlore.dev> <496523.rc2903606654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496523#discussion_r2903618756
X-GitHub-Login: drafolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tonearm/package.nix b/pkgs/by-name/to/tonearm/package.nix
> @@ -1,11 +1,12 @@
> [...]
> +  buildGo126Module,
>    cairo,
>    copyDesktopItems,
>    fetchFromGitea,
>    gdk-pixbuf,
>    glib,
>    glib-networking,
> +  go_1_26,

somehow my LSP didn't refresh or something, only showed the warning after i reopened my IDE :sweat_smile:

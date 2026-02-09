From: "MetehanYurtseven" <MetehanYurtseven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprvoice: init at version 0.1.13
Date: Mon, 09 Feb 2026 14:05:38 +0000
Message-ID: <480836.rc2782836136@nixpkgs.nixlore.dev>
In-Reply-To: <480836.rc2777537411@nixpkgs.nixlore.dev>
References: <480836@nixpkgs.nixlore.dev> <480836.rc2777537411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480836#discussion_r2782836136
X-GitHub-Login: MetehanYurtseven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprvoice/package.nix b/pkgs/by-name/hy/hyprvoice/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  wl-clipboard,
> +  wtype,
> +  ydotool,
> +  libnotify,
> +}:
> +buildGoModule rec {
> +  pname = "hyprvoice";
> +  version = "0.1.13";

I updated the version, adjusted the hashes and tested it using my nixos.

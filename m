From: "MetehanYurtseven" <MetehanYurtseven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprvoice: init at version 0.1.13
Date: Mon, 06 Jul 2026 22:34:12 +0000
Message-ID: <480836.rc3532443817@nixpkgs.nixlore.dev>
In-Reply-To: <480836.rc3501600816@nixpkgs.nixlore.dev>
References: <480836@nixpkgs.nixlore.dev> <480836.rc3501600816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480836#discussion_r3532443817
X-GitHub-Login: MetehanYurtseven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprvoice/package.nix b/pkgs/by-name/hy/hyprvoice/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  wtype,
> +  ydotool,
> +  libnotify,
> +  whisperPkg ? whisper-cpp,
> +}:
> +buildGoModule (finalAttrs: {
> +  pname = "hyprvoice";
> +  version = "1.0.0";

Unfortunately, I'm currently unable to update this because I have no mic to test it. Someone else needs to do this.

Also, I switched to another alternative called whisrs, so I don't think I will maintain this package in the future.

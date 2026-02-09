From: "MetehanYurtseven" <MetehanYurtseven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprvoice: init at version 0.1.13
Date: Mon, 09 Feb 2026 13:54:00 +0000
Message-ID: <480836.rc2782775021@nixpkgs.nixlore.dev>
In-Reply-To: <480836.rc2782566851@nixpkgs.nixlore.dev>
References: <480836@nixpkgs.nixlore.dev> <480836.rc2782566851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480836#discussion_r2782775021
X-GitHub-Login: MetehanYurtseven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprvoice/package.nix b/pkgs/by-name/hy/hyprvoice/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  makeWrapper,
> +  whisper-cpp,
> +  pipewire,
> +  wl-clipboard,
> +  wtype,
> +  ydotool,
> +  libnotify,
> +  withWhisper ? true,

I have added whisper-cpp as optional.
Can be disabled with `hyprvoice.override { withWhisper = false; }`

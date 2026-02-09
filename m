From: "MetehanYurtseven" <MetehanYurtseven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprvoice: init at version 0.1.13
Date: Mon, 09 Feb 2026 15:23:41 +0000
Message-ID: <480836.rc2783247865@nixpkgs.nixlore.dev>
In-Reply-To: <480836.rc2782566851@nixpkgs.nixlore.dev>
References: <480836@nixpkgs.nixlore.dev> <480836.rc2782566851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480836#discussion_r2783247865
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

1e0453678f537364370febb8c921773bd58aadeb

This should be it. I tested it again using my nixos and it works for me.

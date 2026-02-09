From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprvoice: init at version 0.1.13
Date: Mon, 09 Feb 2026 14:42:00 +0000
Message-ID: <480836.rc2783023447@nixpkgs.nixlore.dev>
In-Reply-To: <480836.rc2782566851@nixpkgs.nixlore.dev>
References: <480836@nixpkgs.nixlore.dev> <480836.rc2782566851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480836#discussion_r2783023447
X-GitHub-Login: amadejkastelic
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

> I have added whisper-cpp as optional. Can be disabled with `hyprvoice.override { withWhisper = false; }`

What I meant is that there are two whisper-cpp packages. I think we need to provide an easy way to specify which one should be used. So what I'm suggesting is that whisperPkg is one of: `null`, `whisper-cpp` or `whisper-cpp-vulkan`

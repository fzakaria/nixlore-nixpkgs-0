From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprvoice: init at version 0.1.13
Date: Tue, 30 Jun 2026 20:19:01 +0000
Message-ID: <480836.rc3501600816@nixpkgs.nixlore.dev>
In-Reply-To: <480836.patch.1e0453678f53@nixpkgs.nixlore.dev>
References: <480836@nixpkgs.nixlore.dev> <480836.patch.1e0453678f53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480836#discussion_r3501600816
X-GitHub-Login: bachp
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

@MetehanYurtseven version 1.0.2 is available. Do you want to update before I merge this?

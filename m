From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] speechd: refactor and small improvements
Date: Tue, 16 Dec 2025 00:52:53 +0000
Message-ID: <470797.rc2621318656@nixpkgs.nixlore.dev>
In-Reply-To: <470797.rc2617634635@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev> <470797.rc2617634635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797#discussion_r2621318656
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
> @@ -15,22 +15,33 @@
> [...]
> +  pipewire,
> +
>    withPulse ? false,
>    libpulseaudio,
> +
>    withAlsa ? false,
>    alsa-lib,
> +

I don't know the convention

On several others packages, i have seen this pattern : grouping options and optional dependencies visually with a newline before

I think it is easier to read

Do you want to remove it ?

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] speechd: refactor and small improvements
Date: Fri, 19 Dec 2025 17:40:44 +0000
Message-ID: <470797.rc2635828838@nixpkgs.nixlore.dev>
In-Reply-To: <470797.rc2617634635@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev> <470797.rc2617634635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797#discussion_r2635828838
X-GitHub-Login: jtojnar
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

I believe, lately, we have been moving towards less manual formatting but I do not think there is a clear convention either way.

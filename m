From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify: modernize and refactor
Date: Thu, 15 Oct 2026 12:32:22 +0000
Message-ID: <553987.rc4282979814@nixpkgs.nixlore.dev>
In-Reply-To: <553987.rc3807208997@nixpkgs.nixlore.dev>
References: <553987@nixpkgs.nixlore.dev> <553987.rc3807208997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553987#discussion_r4282979814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
> @@ -65,54 +56,57 @@
> [...]
> +    dbus
> +    at-spi2-core
> +    cups
> +    libGL
> +    udev
> +    systemdLibs
>      libxcb
> +    #libx11

Do we catch when a binary fails? If so I would rather remove them from the other list, to not have commented code.

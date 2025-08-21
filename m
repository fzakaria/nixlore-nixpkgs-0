From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libtatsu: init at 1.0.5; idevicerestore: 1.0.0+date=2023-05-23 -> 1.0.0-unstable-2025-08-21
Date: Thu, 21 Aug 2025 13:34:43 +0000
Message-ID: <435575.rc2291085691@nixpkgs.nixlore.dev>
In-Reply-To: <435575.patch.9e871d5514aa@nixpkgs.nixlore.dev>
References: <435575@nixpkgs.nixlore.dev> <435575.patch.9e871d5514aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435575#discussion_r2291085691
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtatsu/package.nix b/pkgs/by-name/li/libtatsu/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Library handling the communication with Apple's Tatsu Signing Server (TSS)";
> +    homepage = "https://github.com/libimobiledevice/libtatsu";
> +    license = licenses.lgpl21Plus;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ nxm ];

You should add yourself to `maintainers/maintainer-list.nix` in a separate commit before this change

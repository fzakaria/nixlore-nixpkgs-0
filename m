From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma: add mobile
Date: Mon, 17 Nov 2025 14:28:41 +0000
Message-ID: <459790.rc2534298963@nixpkgs.nixlore.dev>
In-Reply-To: <459790.patch.b4e2cfb57cbd@nixpkgs.nixlore.dev>
References: <459790@nixpkgs.nixlore.dev> <459790.patch.b4e2cfb57cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459790#discussion_r2534298963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/mobile/plasma-settings.nix b/pkgs/kde/mobile/plasma-settings.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Settings application for Plasma Mobile";
> +    mainProgram = "plasma-settings";
> +    homepage = "https://invent.kde.org/plasma-mobile/plasma-settings";
> +    # https://invent.kde.org/plasma-mobile/plasma-settings/-/commit/a59007f383308503e59498b3036e1483bca26e35
> +    license = licenses.gpl2Plus;
> +    maintainers = [ ];

same as above

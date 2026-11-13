From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Fri, 13 Nov 2026 15:37:39 +0000
Message-ID: <521460.rc4565354034@nixpkgs.nixlore.dev>
In-Reply-To: <521460.patch.519d3dbfb8e8@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev> <521460.patch.519d3dbfb8e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#discussion_r4565354034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight-stream/package.nix b/pkgs/by-name/gr/greenlight-stream/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +  cairo,
> +  cups,
> +  gtk3,
> +  pango,
> +  libjpeg_original,
> +  libxkbcommon,
> +  unzip,
> +  electron_42,

we need a newer one https://github.com/NixOS/nixpkgs/issues/576496

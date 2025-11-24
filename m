From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux-msm: init packages to support mobile linux
Date: Mon, 24 Nov 2025 18:53:43 +0000
Message-ID: <462279.rc2557361093@nixpkgs.nixlore.dev>
In-Reply-To: <462279.patch.f95b805b421a@nixpkgs.nixlore.dev>
References: <462279@nixpkgs.nixlore.dev> <462279.patch.f95b805b421a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462279#discussion_r2557361093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qrtr/package.nix b/pkgs/by-name/qr/qrtr/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = "5923eea97377f4a3ed9121b358fd919e3659db7b";
> +    hash = "sha256-iHjF/2SQsvB/qC/UykNITH/apcYSVD+n4xA0S/rIfnM=";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    cmake
> +    pkg-config

I suspect that we only need cmake or pkg-config.

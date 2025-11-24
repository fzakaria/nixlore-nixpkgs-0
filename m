From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux-msm: init packages to support mobile linux
Date: Mon, 24 Nov 2025 18:52:39 +0000
Message-ID: <462279.rc2557358794@nixpkgs.nixlore.dev>
In-Reply-To: <462279.patch.d34044c5e214@nixpkgs.nixlore.dev>
References: <462279@nixpkgs.nixlore.dev> <462279.patch.d34044c5e214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462279#discussion_r2557358794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tq/tqftpserv/package.nix b/pkgs/by-name/tq/tqftpserv/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    meson
> +    pkg-config
> +    ninja
> +  ];
> +
> +  patchPhase = ''

This should be postPatch

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux-msm: init packages to support mobile linux
Date: Mon, 24 Nov 2025 18:53:19 +0000
Message-ID: <462279.rc2557360259@nixpkgs.nixlore.dev>
In-Reply-To: <462279.patch.5699a849a7cd@nixpkgs.nixlore.dev>
References: <462279@nixpkgs.nixlore.dev> <462279.patch.5699a849a7cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462279#discussion_r2557360259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmtfs/package.nix b/pkgs/by-name/rm/rmtfs/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    qrtr
> +    qmic
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "andersson";
> +    repo = "rmtfs";
> +    rev = "v${finalAttrs.version}";

This should be tag

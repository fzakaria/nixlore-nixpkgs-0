From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libssc: init at 0.2.2
Date: Mon, 24 Nov 2025 18:57:15 +0000
Message-ID: <462230.rc2557369008@nixpkgs.nixlore.dev>
In-Reply-To: <462230.patch.cda4f9a126c2@nixpkgs.nixlore.dev>
References: <462230@nixpkgs.nixlore.dev> <462230.patch.cda4f9a126c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462230#discussion_r2557369008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libssc/package.nix b/pkgs/by-name/li/libssc/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "DylanVanAssche";
> +    repo = "libssc";
> +    rev = "v${version}";
> +    hash = "sha256-ULENnq2MDbA5s0LPB2/Xlx6OatWYlxXF60s1GPGkhlE=";
> +    fetchSubmodules = true;

We only need this for qrtr , maybe we should rm  libqmi in postPatch to not accidentally link to it.

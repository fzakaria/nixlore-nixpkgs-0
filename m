From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xscreenruler: init at 1.0.2
Date: Fri, 22 Aug 2025 13:05:05 +0000
Message-ID: <435874.rc2293682679@nixpkgs.nixlore.dev>
In-Reply-To: <435874.patch.55024503f61c@nixpkgs.nixlore.dev>
References: <435874@nixpkgs.nixlore.dev> <435874.patch.55024503f61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435874#discussion_r2293682679
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xs/xscreenruler/package.nix b/pkgs/by-name/xs/xscreenruler/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "xscreenruler";
> +  version = "1.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "julian-hoch";
> +    repo = "xscreenruler";
> +    rev = "v${version}";
> +    sha256 =

`sha256` attribute is deprecated in favor of `hash`:
- #325892

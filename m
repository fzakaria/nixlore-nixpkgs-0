From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] android-tv-remote: init at 1.1.3
Date: Fri, 16 Oct 2026 06:27:04 +0000
Message-ID: <573204.rc4291552739@nixpkgs.nixlore.dev>
In-Reply-To: <573204.patch.fd49df2b8a9c@nixpkgs.nixlore.dev>
References: <573204@nixpkgs.nixlore.dev> <573204.patch.fd49df2b8a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573204#discussion_r4291552739
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/android-tv-remote/package.nix b/pkgs/by-name/an/android-tv-remote/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  pname = "android-tv-remote";
> +  version = "1.1.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "erenseymen";
> +    repo = "android-tv-remote";
> +    rev = "v${version}";

change rec to `(finalAttrs: {` and use finalAttrs.version

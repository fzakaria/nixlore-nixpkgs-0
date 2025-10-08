From: "ExtraBytez" <ExtraBytez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cruise: init at 1.1.0
Date: Wed, 08 Oct 2025 01:03:01 +0000
Message-ID: <449342.rc2412268795@nixpkgs.nixlore.dev>
In-Reply-To: <449342.rc2412216257@nixpkgs.nixlore.dev>
References: <449342@nixpkgs.nixlore.dev> <449342.rc2412216257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449342#discussion_r2412268795
X-GitHub-Login: ExtraBytez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cruise/package.nix b/pkgs/by-name/cr/cruise/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildGoModule rec {
> +  pname = "cruise";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "NucleoFusion";
> +    repo = "cruise";
> +    rev = "v${version}";

corrected

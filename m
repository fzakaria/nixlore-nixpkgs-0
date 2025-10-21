From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hypr{launcher,pwcenter,toolkit,wire}: init at 0.1.0
Date: Tue, 21 Oct 2025 22:03:34 +0000
Message-ID: <453264.rc2449816185@nixpkgs.nixlore.dev>
In-Reply-To: <453264.rc2449722554@nixpkgs.nixlore.dev>
References: <453264@nixpkgs.nixlore.dev> <453264.rc2449722554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453264#discussion_r2449816185
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlauncher/package.nix b/pkgs/by-name/hy/hyprlauncher/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +gcc15Stdenv.mkDerivation (finalAttrs: {
> +  pname = "hyprlauncher";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "hyprwm";
> +    repo = "hyprlauncher";
> +    rev = "v${finalAttrs.version}";

You're right.
I copied it from hyprpaper, I think, so it should be changed there too.

From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pike: init at v8.0.2020
Date: Tue, 22 Jul 2025 06:20:44 +0000
Message-ID: <427071.rc2221347461@nixpkgs.nixlore.dev>
In-Reply-To: <427071.rc2221243297@nixpkgs.nixlore.dev>
References: <427071@nixpkgs.nixlore.dev> <427071.rc2221243297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427071#discussion_r2221347461
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
> @@ -0,0 +1,214 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "pike";
> +  version = "v8.0.2020";
> +
> +  src = fetchFromGitHub {
> +    owner = "pikelang";
> +    repo = "Pike";
> +    rev = finalAttrs.version;

Why don't we use the tag version in the package version field itself?

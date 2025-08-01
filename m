From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland-bongocat: init at 1.2.1
Date: Fri, 01 Aug 2025 01:00:02 +0000
Message-ID: <429989.rc2246651652@nixpkgs.nixlore.dev>
In-Reply-To: <429989.patch.d51ae0f79a29@nixpkgs.nixlore.dev>
References: <429989@nixpkgs.nixlore.dev> <429989.patch.d51ae0f79a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429989#discussion_r2246651652
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayland-bongocat/package.nix b/pkgs/by-name/wa/wayland-bongocat/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "wayland-bongocat";
> +  version = "1.2.1";
> +  src = fetchFromGitHub {
> +    owner = "saatvik333";
> +    repo = "wayland-bongocat";
> +    rev = "v${version}";
> +    sha256 = "sha256-mtbw4UW5I2et2cVWrkCKWbG0p3tDGhgmHfH60OHvPkI=";

```suggestion
    hash = "sha256-mtbw4UW5I2et2cVWrkCKWbG0p3tDGhgmHfH60OHvPkI=";
```

From: "akotro" <akotro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rogitproxy: init at 0-unstable-2026-11-21
Date: Tue, 20 Oct 2026 12:33:54 +0000
Message-ID: <563144.rc4324959283@nixpkgs.nixlore.dev>
In-Reply-To: <563144.rc4319738720@nixpkgs.nixlore.dev>
References: <563144@nixpkgs.nixlore.dev> <563144.rc4319738720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563144#discussion_r4324959283
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rogitproxy/package.nix b/pkgs/by-name/ro/rogitproxy/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = "4d969f5df8ebe3d101221cb3116c689552a8f469";
> +    hash = "sha256-S1SPw0mm1PcL2CTcOXoHbWnSYlCr3vrW+R7odktS6BU=";
> +  };
> +
> +  vendorHash = "sha256-V4yY+40Rv/vlCIVALHFHRgJKZBXk7Whl/J5qINfBhaE=";
> +
> +  nativeBuildInputs = [
> +    git

Good point, nativeCheckInputs with gitMinimal is enough. Thanks for catching that.

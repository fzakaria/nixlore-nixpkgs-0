From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] webcamize: init at 2.0.1
Date: Sat, 29 Nov 2025 09:56:41 +0000
Message-ID: <466081.rc2572926987@nixpkgs.nixlore.dev>
In-Reply-To: <466081.patch.dbee94c36d52@nixpkgs.nixlore.dev>
References: <466081@nixpkgs.nixlore.dev> <466081.patch.dbee94c36d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466081#discussion_r2572926987
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webcamize/package.nix b/pkgs/by-name/we/webcamize/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    repo = "webcamize";
> +    rev = "v${version}";
> +    hash = "sha256-rmATEcAcngCHidMFXNocrhP06LKNLEb+9jfFMGL4AKU=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    makeWrapper

I don't see why you would need that wrapper

From: "0xgsvs" <0xgsvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfpool: init at 1.2.0
Date: Fri, 24 Apr 2026 02:38:37 +0000
Message-ID: <509048.rc3135140134@nixpkgs.nixlore.dev>
In-Reply-To: <509048.rc3134187343@nixpkgs.nixlore.dev>
References: <509048@nixpkgs.nixlore.dev> <509048.rc3134187343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509048#discussion_r3135140134
X-GitHub-Login: 0xgsvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfpool/package.nix b/pkgs/by-name/su/surfpool/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    hash = "sha256-PGCzlnu7YxueQ16uae2818I9vXWdMRFRGaFzg2DIIgo=";
> +    fetchSubmodules = true;
> +  };
> +
> +  cargoHash = "sha256-ephKNAJ9PtTz/EN9dGFn6LnIySU0g/GNz8Jg9JDKTSI=";
> +
> +  postPatch = ''
> +    # instead of downloading the surfpool-web-ui at build time, we fetch it beforehand and use it

done.
Thanks for being patient.

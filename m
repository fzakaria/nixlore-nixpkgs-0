From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Sun, 23 Aug 2026 02:24:07 +0000
Message-ID: <548099.rc3837524935@nixpkgs.nixlore.dev>
In-Reply-To: <548099.rc3837446079@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev> <548099.rc3837446079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#discussion_r3837524935
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sable-desktop/package.nix b/pkgs/by-name/sa/sable-desktop/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +      ;
> +    inherit pnpm;
> +    fetcherVersion = 3;
> +    hash = "sha256-BPUVRre9+SXV0wrZxT0PeHl7YWv6+DmPDjy57gpt8hc=";
> +  };
> +
> +  env = {
> +    VITE_BUILD_HASH = finalAttrs.src.rev;

seconded, for sable-unwrapped I just set this to "nix" (had to be set to *something* iirc).

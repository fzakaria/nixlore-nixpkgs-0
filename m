From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sun, 05 Apr 2026 20:54:51 +0000
Message-ID: <506150.rc3037344657@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3037328205@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3037328205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3037344657
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    };
> +    x86_64-linux = {
> +      platform = "glnxa64";
> +      hash = "sha256-lsCa2xT0mXUGunNcs2PsE04ItOOybxlQhmNuKa/qs6M=";
> +    };
> +  };
> +
> +  platformInfo = sources.${stdenv.hostPlatform.system};

Also note that the platform attribute is also used in tests

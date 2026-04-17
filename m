From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unnix: init at 0.1.1
Date: Fri, 17 Apr 2026 05:49:49 +0000
Message-ID: <510775.rc3098151806@nixpkgs.nixlore.dev>
In-Reply-To: <510775.rc3097721938@nixpkgs.nixlore.dev>
References: <510775@nixpkgs.nixlore.dev> <510775.rc3097721938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510775#discussion_r3098151806
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unnix/package.nix b/pkgs/by-name/un/unnix/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    GENERATE_ARTIFACTS = "artifacts";
> +    ZSTD_SYS_USE_PKG_CONFIG = true;
> +  };
> +
> +  # tests try to access ~/.cache/unnix
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';

sorry yes i meant `nativeCheckInputs`. was typing and walking lol

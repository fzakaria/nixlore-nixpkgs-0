From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-actions-lock: init at 0.2.0
Date: Wed, 30 Sep 2026 14:39:46 +0000
Message-ID: <568617.rc4145851966@nixpkgs.nixlore.dev>
In-Reply-To: <568617.rc4145617992@nixpkgs.nixlore.dev>
References: <568617@nixpkgs.nixlore.dev> <568617.rc4145617992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568617#discussion_r4145851966
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-actions-lock/package.nix b/pkgs/by-name/gh/gh-actions-lock/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--use-github-releases"
> +        "--version-regex=^v([0-9.]+)$"
> +      ];
> +    };
> +  };

Upstream uses some `-rc` tags, and as far as I know, `--use-github-releases` is not a default option in nix-update-script. Sorry if the default has changed, because I didn't check the latest status.

https://github.com/user-attachments/assets/2c0f9e06-dbfc-4c7e-910d-b25ae7353c37

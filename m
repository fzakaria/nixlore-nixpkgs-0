From: "b12f" <b12f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openproject: init at 17.9.1
Date: Wed, 18 Feb 2026 17:04:29 +0000
Message-ID: <491672.rc2823443379@nixpkgs.nixlore.dev>
In-Reply-To: <491672.rc2822487056@nixpkgs.nixlore.dev>
References: <491672@nixpkgs.nixlore.dev> <491672.rc2822487056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491672#discussion_r2823443379
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openproject/package.nix b/pkgs/by-name/op/openproject/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +
> +  passthru = { inherit rubyEnv openprojectStatePath; };
> +
> +  meta = {
> +    description = "Open-source project management web application";
> +    homepage = "https://www.openproject.org";
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ onny ];

Myself too, and I think @teutat3s would be up as well. We've been maintaining this @ https://git.momo.koeln/momo/openproject-nix

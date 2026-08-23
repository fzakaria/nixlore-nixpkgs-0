From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Sun, 23 Aug 2026 01:29:30 +0000
Message-ID: <548099.rc3837445467@nixpkgs.nixlore.dev>
In-Reply-To: <548099.patch.e51deffaafab@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev> <548099.patch.e51deffaafab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#discussion_r3837445467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sable-desktop/package.nix b/pkgs/by-name/sa/sable-desktop/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +
> +  pname = "sable-desktop";
> +  version = "1.21.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "SableClient";
> +    repo = "Sable";
> +    rev = "7675aa1520c141f2c7926dfe79473f513f150416";

Please use the tag https://github.com/SableClient/Sable/releases/tag/v1.21.0

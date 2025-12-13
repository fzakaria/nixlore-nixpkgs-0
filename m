From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sasview: 5.0.6 -> 6.1.1
Date: Sat, 13 Dec 2025 17:08:52 +0000
Message-ID: <449089.rc2616419339@nixpkgs.nixlore.dev>
In-Reply-To: <449089.rc2616374270@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev> <449089.rc2616374270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089#discussion_r2616419339
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/ausaxs/package.nix b/pkgs/by-name/au/ausaxs/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +  python3,
> +  pkg-config,
> +  cairo,
> +  gtk3,
> +}:
> +
> +let
> +  dlib = fetchFromGitHub {

This requires modifying the project, which is beyond my capabilities.

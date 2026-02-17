From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokstat: init at 0.5.0
Date: Tue, 17 Feb 2026 08:35:00 +0000
Message-ID: <490997.rc2815620072@nixpkgs.nixlore.dev>
In-Reply-To: <490997.rc2814344378@nixpkgs.nixlore.dev>
References: <490997@nixpkgs.nixlore.dev> <490997.rc2814344378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490997#discussion_r2815620072
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tokstat/package.nix b/pkgs/by-name/to/tokstat/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  fetchFromGitHub,
> +  pkg-config,
> +  installShellFiles,
> +  openssl,
> +  dbus,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

Thank you, I now did!

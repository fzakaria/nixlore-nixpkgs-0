From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokstat: init at 0.5.0
Date: Tue, 17 Feb 2026 07:52:02 +0000
Message-ID: <490997.rc2815470182@nixpkgs.nixlore.dev>
In-Reply-To: <490997.rc2814305408@nixpkgs.nixlore.dev>
References: <490997@nixpkgs.nixlore.dev> <490997.rc2814305408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490997#discussion_r2815470182
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tokstat/package.nix b/pkgs/by-name/to/tokstat/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "tokstat";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "pbek";
> +    repo = "tokstat";
> +    rev = "v${version}";

Thank you very much!

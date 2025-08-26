From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _0xffff: init at 0.10
Date: Tue, 26 Aug 2025 10:19:51 +0000
Message-ID: <434440.rc2300525560@nixpkgs.nixlore.dev>
In-Reply-To: <434440.rc2300080316@nixpkgs.nixlore.dev>
References: <434440@nixpkgs.nixlore.dev> <434440.rc2300080316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434440#discussion_r2300525560
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_0xffff/package.nix b/pkgs/by-name/_0/_0xffff/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "0xFFFF";
> +  version = "0.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "pali";
> +    repo = finalAttrs.pname;

Thanks, fixed.

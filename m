From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _0xffff: init at 0.10
Date: Tue, 26 Aug 2025 07:34:41 +0000
Message-ID: <434440.rc2300080316@nixpkgs.nixlore.dev>
In-Reply-To: <434440.patch.6c6fdfe3d869@nixpkgs.nixlore.dev>
References: <434440@nixpkgs.nixlore.dev> <434440.patch.6c6fdfe3d869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434440#discussion_r2300080316
X-GitHub-Login: GaetanLepage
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

It is preferred to hard-code the repo name here and not re-use `pname`.

From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cups3: Init Module and Packages
Date: Fri, 03 Jul 2026 08:59:53 +0000
Message-ID: <537916.rc3518727953@nixpkgs.nixlore.dev>
In-Reply-To: <537916.patch.8f890fb90bf6@nixpkgs.nixlore.dev>
References: <537916@nixpkgs.nixlore.dev> <537916.patch.8f890fb90bf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537916#discussion_r3518727953
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pappl2/package.nix b/pkgs/by-name/pa/pappl2/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "pappl";
> +  version = "2.0b1-unstable-2026-07-01";
> +
> +  src = fetchFromGitHub {
> +    owner = "nick-linux8";

Same issue here with fork

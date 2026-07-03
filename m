From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cups3: Init Module and Packages
Date: Fri, 03 Jul 2026 09:02:48 +0000
Message-ID: <537916.rc3518749339@nixpkgs.nixlore.dev>
In-Reply-To: <537916.patch.ca562c2f88bf@nixpkgs.nixlore.dev>
References: <537916@nixpkgs.nixlore.dev> <537916.patch.ca562c2f88bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537916#discussion_r3518749339
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-local/package.nix b/pkgs/by-name/cu/cups-local/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "cups-local";
> +  version = "3.0b1-unstable-2026-07-01";
> +
> +  src = fetchFromGitHub {
> +    owner = "nick-linux8";

Same issue here with fork ownership

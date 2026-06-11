From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbida: 2.14->2.15
Date: Thu, 11 Jun 2026 18:10:09 +0000
Message-ID: <530373.rc3398109495@nixpkgs.nixlore.dev>
In-Reply-To: <530373.patch.75d56b550774@nixpkgs.nixlore.dev>
References: <530373@nixpkgs.nixlore.dev> <530373.patch.75d56b550774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530373#discussion_r3398109495
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fb/fbida/package.nix b/pkgs/by-name/fb/fbida/package.nix
> @@ -1,88 +1,87 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "http://dl.bytesex.org/releases/fbida/fbida-${finalAttrs.version}.tar.gz";
> -    sha256 = "0f242mix20rgsqz1llibhsz4r2pbvx6k32rmky0zjvnbaqaw1dwm";
> +  src = fetchFromGitLab {
> +    owner = "kraxel";
> +    repo = "fbida";
> +    tag = "fbida-${finalAttrs.version}-1";

Shouldn't the version be `2.15-1`?

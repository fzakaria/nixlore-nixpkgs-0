From: "sudosubin" <sudosubin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor-cli: init at 0-unstable-2025-08-22
Date: Sat, 09 Aug 2025 00:47:21 +0000
Message-ID: <432035.rc2264166797@nixpkgs.nixlore.dev>
In-Reply-To: <432035.rc2263726845@nixpkgs.nixlore.dev>
References: <432035@nixpkgs.nixlore.dev> <432035.rc2263726845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432035#discussion_r2264166797
X-GitHub-Login: sudosubin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cursor-agent/package.nix b/pkgs/by-name/cu/cursor-agent/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +let
> +  inherit (stdenv) hostPlatform;
> +  version = "2025.08.08-f57cb59";
> +
> +  sources = {
> +    x86_64-linux = fetchurl {
> +      url = "https://downloads.cursor.com/lab/${version}/linux/x64/agent-cli-package.tar.gz";
> +      hash = "sha256-AwwfNJU4+ndvO5DAY7cfpKBVqQz7QiCB4IPY57Ri2iQ=";

I'm wondering if I made a mistake or if the hash actually changed. I just reflected it in https://github.com/NixOS/nixpkgs/pull/432035/commits/0897ec3cffb524b2b5dead0b63fa5c57842e09d9.

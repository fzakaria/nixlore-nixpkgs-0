From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Thu, 06 Aug 2026 20:35:07 +0000
Message-ID: <471079.rc3731742423@nixpkgs.nixlore.dev>
In-Reply-To: <471079.rc3719161074@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev> <471079.rc3719161074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#discussion_r3731742423
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ark/wrapper.nix b/pkgs/by-name/ar/ark/wrapper.nix
> @@ -0,0 +1,71 @@
> [...]
> +  lib,
> +  runCommand,
> +  R,
> +  ark,
> +  jq,
> +  makeWrapper,
> +  rPackages,
> +  recommendedPackages ? with rPackages; [

Well it's duplicating a long random list of packages and will almost certainly drift over time. If we want to reuse this then it should be refactored to a common location.

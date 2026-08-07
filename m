From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Fri, 07 Aug 2026 14:31:14 +0000
Message-ID: <471079.rc3736483204@nixpkgs.nixlore.dev>
In-Reply-To: <471079.rc3719161074@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev> <471079.rc3719161074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#discussion_r3736483204
X-GitHub-Login: Th1nkK1D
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

Totally agreed, just not sure how and who should do this in such a huge project 😅

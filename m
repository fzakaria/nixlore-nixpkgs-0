From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutter: fix build with shiboken 6.11
Date: Mon, 04 May 2026 23:26:39 +0000
Message-ID: <516154.rc3185124283@nixpkgs.nixlore.dev>
In-Reply-To: <516154.rc3183604476@nixpkgs.nixlore.dev>
References: <516154@nixpkgs.nixlore.dev> <516154.rc3183604476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516154#discussion_r3185124283
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/cutter.nix b/pkgs/development/tools/analysis/rizin/cutter.nix
> @@ -35,6 +35,14 @@ let
>        fetchSubmodules = true;
>      };
>  
> +    patches = [
> +      (fetchpatch2 {
> +        name = "fix-shiboken6-type-index-case.patch";
> +        url = "https://github.com/rizinorg/cutter/commit/e945967984bc4f3f6127136b2cd170df24fbfaf3.patch?full_index=1";

Agreed.

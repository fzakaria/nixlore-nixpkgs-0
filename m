From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeldoc: init at 0.5.22
Date: Sun, 07 Dec 2025 01:15:06 +0000
Message-ID: <466475.rc2595762125@nixpkgs.nixlore.dev>
In-Reply-To: <466475.rc2595704389@nixpkgs.nixlore.dev>
References: <466475@nixpkgs.nixlore.dev> <466475.rc2595704389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466475#discussion_r2595762125
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/babeldoc/package.nix b/pkgs/by-name/ba/babeldoc/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-ArLTv5AjpUdbsN8bQs03ATwg5ugXetld2FmHhicU8OE=";
> +  };
> +
> +  patches = [
> +    (fetchpatch2 {
> +      name = "rename-python-levenshtein-to-levenshtein";
> +      url = "https://github.com/funstory-ai/BabelDOC/pull/542.patch";

Added `?full_index=1`.

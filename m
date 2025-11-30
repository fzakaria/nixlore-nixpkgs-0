From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeldoc: init at 0.5.22
Date: Sun, 30 Nov 2025 05:20:45 +0000
Message-ID: <466475.rc2573359334@nixpkgs.nixlore.dev>
In-Reply-To: <466475.r3520953737@nixpkgs.nixlore.dev>
References: <466475@nixpkgs.nixlore.dev> <466475.r3520953737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466475#discussion_r2573359334
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/babeldoc/default.nix b/pkgs/development/python-modules/babeldoc/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-vBlrsJN/VkwmpBzZAqyZAxz5W2vgWx/jbUzvyzeKtUc=";
> +  };
> +
> +  patches = [
> +    (fetchpatch2 {
> +      name = "rename-python-levenshtein-to-levenshtein";
> +      url = "https://github.com/funstory-ai/BabelDOC/pull/542.patch";

Please use `sustituteInPlace` while the PR isn't merged.

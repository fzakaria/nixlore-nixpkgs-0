From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stringzilla: init as standalone library from python package
Date: Sun, 21 Jun 2026 22:40:28 +0000
Message-ID: <528372.rc3449168178@nixpkgs.nixlore.dev>
In-Reply-To: <528372.patch.7d50d278418d@nixpkgs.nixlore.dev>
References: <528372@nixpkgs.nixlore.dev> <528372.patch.7d50d278418d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528372#discussion_r3449168178
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stringzilla/package.nix b/pkgs/by-name/st/stringzilla/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = "stringzilla";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-yAxHOcxS4YYX0lvKwUExIBFBM5RDyFgeW9QA0WZBthA=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "-Werror;" ""

Can you add a comment with the reason?

From: "dmitriiStepanidenko" <dmitriiStepanidenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealist: 3.2.4 -> 3.5.3
Date: Mon, 01 Sep 2025 16:49:49 +0000
Message-ID: <432234.rc2314346420@nixpkgs.nixlore.dev>
In-Reply-To: <432234.rc2313762161@nixpkgs.nixlore.dev>
References: <432234@nixpkgs.nixlore.dev> <432234.rc2313762161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432234#discussion_r2314346420
X-GitHub-Login: dmitriiStepanidenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -46,28 +46,48 @@ let
> [...]
> +    ];
> +    nativeBuildInputs = [ bun ];
> +    dontConfigure = true;
> +    buildPhase = ''
> +      runHook preBuild
> +      ls
> +      bun install --no-progress --frozen-lockfile
> +      ls

Yep. Sorry for that. did not notice

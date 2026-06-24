From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tack: init at 1.0.0; init module
Date: Wed, 24 Jun 2026 14:50:41 +0000
Message-ID: <533815.rc3468029430@nixpkgs.nixlore.dev>
In-Reply-To: <533815.patch.de643f257ba6@nixpkgs.nixlore.dev>
References: <533815@nixpkgs.nixlore.dev> <533815.patch.de643f257ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533815#discussion_r3468029430
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tack/package.nix b/pkgs/by-name/ta/tack/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "manic-systems";
> +    repo = "tack";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-HOie9E1cVjloXbRt+Frz8ZalsU/sklhklBr2yHyclm8=";
> +  };
> +
> +  __structuredAttrs = true;

iirc the same ling that enforces `__structuredAttrs` also requires` `strictDeps = true` to be set.

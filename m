From: "twicefoldampersands" <twicefoldampersands@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qss-m: init at 1.6.5
Date: Sun, 08 Mar 2026 20:34:46 +0000
Message-ID: <497090.rc2902385621@nixpkgs.nixlore.dev>
In-Reply-To: <497090.rc2901687789@nixpkgs.nixlore.dev>
References: <497090@nixpkgs.nixlore.dev> <497090.rc2901687789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497090#discussion_r2902385621
X-GitHub-Login: twicefoldampersands
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qss-m/package.nix b/pkgs/by-name/qs/qss-m/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "timbergeron";
> +    repo = "QSS-M";
> +    tag = finalAttrs.version;
> +    hash = "sha256-Dm9NsSe6+V1bBgtANl1R9Rvir4QkiQUCi0jdYBqevPA=";
> +  };
> +
> +  sourceRoot = "source/Quake";

Tested this on my end: it works just fine and is a much cleaner implementation than what I had come up with.

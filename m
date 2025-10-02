From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] version-cli: init at 0.1.0
Date: Thu, 02 Oct 2025 14:22:07 +0000
Message-ID: <447980.rc2399017740@nixpkgs.nixlore.dev>
In-Reply-To: <447980.rc2399003068@nixpkgs.nixlore.dev>
References: <447980@nixpkgs.nixlore.dev> <447980.rc2399003068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447980#discussion_r2399017740
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/version-cli/package.nix b/pkgs/by-name/ve/version-cli/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    version = ver;
> +
> +    src = fetchFromGitHub {
> +      owner = "asciimoth";
> +      repo = "version";
> +      rev = "v${ver}";
> +      hash = "sha256-TOmShw4nRyTWv2F0/p9X5WHjLSUz/dYCkp6/+NrILGo=";
> +    };

No you're using the correct formatter. My version should also pass `nixfmt`, I'm just encouraging you to drop the `ver` and set `version` directly, since the extra indirection isn't necessary.

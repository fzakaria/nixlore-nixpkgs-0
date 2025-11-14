From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headson: init at 0.17.1
Date: Fri, 14 Nov 2025 21:22:24 +0000
Message-ID: <457950.rc2528968903@nixpkgs.nixlore.dev>
In-Reply-To: <457950.rc2525588501@nixpkgs.nixlore.dev>
References: <457950@nixpkgs.nixlore.dev> <457950.rc2525588501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457950#discussion_r2528968903
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headson/package.nix b/pkgs/by-name/he/headson/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    repo = "headson";
> +    tag = "v${finalAttrs.version}";
> +    hash =
> +      if stdenvNoCC.isDarwin then
> +        "sha256-Fnba2XlEZo+KTmVSvqrg2OswCOrw7y+LP/4WXxxRiFg="
> +      else
> +        "sha256-XruOpiurs1SJeVlZObUSSygOt+jX2bqPXhEQFblVVfQ=";
> +  };

Could you please elaborate on that?

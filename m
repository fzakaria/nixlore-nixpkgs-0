From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headson: init at 0.17.1
Date: Sun, 18 Oct 2026 22:09:34 +0000
Message-ID: <457950.rc4308976361@nixpkgs.nixlore.dev>
In-Reply-To: <457950.rc2525588501@nixpkgs.nixlore.dev>
References: <457950@nixpkgs.nixlore.dev> <457950.rc2525588501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457950#discussion_r4308976361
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

Opened kantord/headson#539 to remove the duplicate file upstream.  Until that's in a release, `postFetch` deletes both files.

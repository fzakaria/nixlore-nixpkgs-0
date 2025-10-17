From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patreon-dl: init at 3.3.1
Date: Fri, 17 Oct 2025 20:35:20 +0000
Message-ID: <453013.rc2441187345@nixpkgs.nixlore.dev>
In-Reply-To: <453013.patch.a0ef726d24e5@nixpkgs.nixlore.dev>
References: <453013@nixpkgs.nixlore.dev> <453013.patch.a0ef726d24e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453013#discussion_r2441187345
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/patreon-dl/package.nix b/pkgs/by-name/pa/patreon-dl/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  version = "3.3.1";
> +  src = fetchFromGitHub {
> +    owner = "patrickkfkan";
> +    repo = "patreon-dl";
> +    rev = "v${version}";
> +    hash = "sha256-9mBaQX51T41UW+RM3KXaof6AtnNmszBsOLcbLyvFtI0=";
> +  };
> +  PUPPETEER_SKIP_DOWNLOAD = "true";

```suggestion
  env.PUPPETEER_SKIP_DOWNLOAD = "true";
```

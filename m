From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Wed, 26 Aug 2026 14:33:48 +0000
Message-ID: <555814.rc3863836518@nixpkgs.nixlore.dev>
In-Reply-To: <555814.rc3861818793@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev> <555814.rc3861818793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#discussion_r3863836518
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code-desktop/package.nix b/pkgs/by-name/t3/t3code-desktop/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +  enableOpencode ? false,
> +  opencode,
> +  enableResourceMonitor ? true,
> +  t3code,
> +}:
> +
> +let
> +  appName = "T3 Code (Alpha)";

I do believe it's still alpha? think it's from upstream branding.

Just saw new release, should I update this pr or wait for merge?

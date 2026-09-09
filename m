From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule.goModules: enable strictDeps, __structuredAttrs
Date: Wed, 09 Sep 2026 20:15:30 +0000
Message-ID: <555294.rc3972616931@nixpkgs.nixlore.dev>
In-Reply-To: <555294.rc3967325910@nixpkgs.nixlore.dev>
References: <555294@nixpkgs.nixlore.dev> <555294.rc3967325910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555294#discussion_r3972616931
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/tests/goModules/package.nix b/pkgs/build-support/go/tests/goModules/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  talosctl,
> +  cloudquery,
> +  rdpgw,
> +  ...
> +}:
> +
> +lib.recurseIntoAttrs {
> +  # for proxyVendor = true;

hmm indeed that would be problematic. I think perhaps the best solution here is to not use existing packages but craft example tests instead.

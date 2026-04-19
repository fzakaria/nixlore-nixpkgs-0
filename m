From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Sun, 19 Apr 2026 19:48:55 +0000
Message-ID: <447604.rc3107407139@nixpkgs.nixlore.dev>
In-Reply-To: <447604.rc2984432560@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev> <447604.rc2984432560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#discussion_r3107407139
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glide-browser/package.nix b/pkgs/by-name/gl/glide-browser/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +
> +    nativeBuildInputs = [
> +      git
> +      nodejs
> +      python3
> +      pkg-config
> +      pnpm
> +      pnpmConfigHook

Can you switch to `gitMinimal` and `python3Minimal` like how I suggested?

From: "aidandenlinger" <aidandenlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghtkn: init at 0.4.1
Date: Wed, 07 Oct 2026 18:26:55 +0000
Message-ID: <569935.rc4210485730@nixpkgs.nixlore.dev>
In-Reply-To: <569935.patch.7dce9aa13f1f@nixpkgs.nixlore.dev>
References: <569935@nixpkgs.nixlore.dev> <569935.patch.7dce9aa13f1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569935#discussion_r4210485730
X-GitHub-Login: aidandenlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghtkn/package.nix b/pkgs/by-name/gh/ghtkn/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  buildGo127Module,
> +  fetchFromGitHub,
> +  installShellFiles,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +buildGo127Module (finalAttrs: {

`ghtkn` [requires go 1.27](https://github.com/suzuki-shunsuke/ghtkn/blob/d481c1237134859ba5946589e7490f410f461c02/go.mod#L3), `buildGoModule` is currently on go 1.26. I'll swap this in a future PR to `buildGoModule` [once it's bumped.](https://github.com/NixOS/nixpkgs/pull/570062)

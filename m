From: "skwig" <skwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freelens: init at 1.10.3
Date: Sat, 25 Jul 2026 12:10:19 +0000
Message-ID: <537587.rc3650142735@nixpkgs.nixlore.dev>
In-Reply-To: <537587.rc3539533040@nixpkgs.nixlore.dev>
References: <537587@nixpkgs.nixlore.dev> <537587.rc3539533040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537587#discussion_r3650142735
X-GitHub-Login: skwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freelens/package.nix b/pkgs/by-name/fr/freelens/package.nix
> @@ -0,0 +1,217 @@
> [...]
> +  k8sProxy = buildGoModule rec {
> +    pname = "freelens-k8s-proxy";
> +    version = "1.7.0";
> +
> +    src = fetchFromGitHub {
> +      owner = "freelensapp";
> +      repo = "freelens-k8s-proxy";
> +      rev = "v${version}";

You're right, I updated `fetchFromGitHub` calls to use `tag` instead.

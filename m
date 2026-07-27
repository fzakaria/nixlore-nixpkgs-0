From: "ryuryu333" <ryuryu333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-infra: init at 0.13.0
Date: Mon, 27 Jul 2026 14:32:43 +0000
Message-ID: <545978.rc3658145808@nixpkgs.nixlore.dev>
In-Reply-To: <545978.rc3657711972@nixpkgs.nixlore.dev>
References: <545978@nixpkgs.nixlore.dev> <545978.rc3657711972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545978#discussion_r3658145808
X-GitHub-Login: ryuryu333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-infra/package.nix b/pkgs/by-name/gh/gh-infra/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  pname = "gh-infra";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "babarot";
> +    repo = "gh-infra";
> +    tag = "v${version}";

Thanks, updated to use finalAttrs.

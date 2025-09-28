From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-ci-linter: init at 2.4.0
Date: Sun, 28 Sep 2025 21:07:53 +0000
Message-ID: <445230.rc2386340342@nixpkgs.nixlore.dev>
In-Reply-To: <445230.rc2386328512@nixpkgs.nixlore.dev>
References: <445230@nixpkgs.nixlore.dev> <445230.rc2386328512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445230#discussion_r2386340342
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-ci-linter/package.nix b/pkgs/by-name/gi/gitlab-ci-linter/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +  env.CGO_ENABLED = 0;
> +
> +  meta = {
> +    description = ".gitlab-ci.yml lint helper tool";
> +    homepage = "https://gitlab.com/orobardet/gitlab-ci-linter";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;

Strange to have this as a default; sure, if it is accepted amongst nix-devs, it is fine by me :)

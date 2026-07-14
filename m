From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vue-language-server: 3.3.6 -> 3.3.7
Date: Tue, 14 Jul 2026 20:06:05 +0000
Message-ID: <541901.rc3582266071@nixpkgs.nixlore.dev>
In-Reply-To: <541901.patch.62a232f00916@nixpkgs.nixlore.dev>
References: <541901@nixpkgs.nixlore.dev> <541901.patch.62a232f00916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541901#discussion_r3582266071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
> @@ -6,38 +6,36 @@
> [...]
>      owner = "vuejs";
>      repo = "language-tools";
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-uiYhVVRiHyq+0S8czBY082vsqtCPqj29K9DjH0f+8u4=";
> +    hash = "sha256-+jtnbSZFvRwl03iW6u6pZXMuql1LxIQZaPPaQUL+saQ=";
>    };
>  
> -  patches = [ ./add-pkg-pr-new-integrities.patch ];

We can probably delete that file

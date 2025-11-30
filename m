From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workset: init at 0.2.1
Date: Sun, 30 Nov 2025 11:28:39 +0000
Message-ID: <465445.rc2573598428@nixpkgs.nixlore.dev>
In-Reply-To: <465445.rc2573597494@nixpkgs.nixlore.dev>
References: <465445@nixpkgs.nixlore.dev> <465445.rc2573597494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465445#discussion_r2573598428
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/workset/package.nix b/pkgs/by-name/wo/workset/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "fossable";
> +    repo = "workset";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-QPptJEeeyylSyC6RA1yRSPF7M81AGop/NYHJsTHFwkw=";
> +  };
> +

Oh, seems like it's using `gix`. But it is required for the test. Is this why you disabled the test?

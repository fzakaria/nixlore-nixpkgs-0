From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Sat, 09 May 2026 21:59:03 +0000
Message-ID: <514876.rc3213951477@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3213220758@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3213220758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3213951477
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +    singular
> +    texinfo
> +    time
> +    topcom
> +    xz
> +  ];
> +
> +  nativeBuildInputs = [

Looking at [this](https://github.com/NixOS/nixpkgs/blob/e8c32edb37d9b662de7f383bed4faa754fea86e9/pkgs/applications/editors/emacs/site-start.el#L8) I think things should work if e.g. one adds `macaulay2` to `environment.systemPackages`.

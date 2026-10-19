From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bum: init at 2.3
Date: Mon, 19 Oct 2026 15:49:58 +0000
Message-ID: <504310.rc4315901221@nixpkgs.nixlore.dev>
In-Reply-To: <504310.patch.74f1982916b4@nixpkgs.nixlore.dev>
References: <504310@nixpkgs.nixlore.dev> <504310.patch.74f1982916b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504310#discussion_r4315901221
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bum/package.nix b/pkgs/by-name/bu/bum/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    makeWrapper
> +  ];
> +
> +  # Some upstream zsh scripts lack a shebang, so add one for patchShebangs

If they don't have shebangs, are they supposed to be executed directly at all?

From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Tue, 12 May 2026 14:22:13 +0000
Message-ID: <514876.rc3227187847@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3226890459@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3226890459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3227187847
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,272 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    bison
> +    emacs-nox
> +    flex
> +    gdbm

Sorry, @MiniHarinn, I just want to make sure: would it be better to split `gdbm` or just keep it in `buildInputs` and `nativeBuildInputs`?

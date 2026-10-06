From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffle: init at 0.5.5
Date: Tue, 06 Oct 2026 13:44:40 +0000
Message-ID: <563908.rc4196019652@nixpkgs.nixlore.dev>
In-Reply-To: <563908.patch.d22a173d49eb@nixpkgs.nixlore.dev>
References: <563908@nixpkgs.nixlore.dev> <563908.patch.d22a173d49eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563908#discussion_r4196019652
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diffle/package.nix b/pkgs/by-name/di/diffle/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    makeBinaryWrapper
> +    versionCheckHook
> +  ];
> +
> +  # The test suite builds real repositories with `git` and drives `diffle pr`
> +  # against a stub `gh` it puts on `PATH` itself.

I think some of the comments here are kinda redundant.

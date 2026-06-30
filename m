From: "luytan" <luytan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Tue, 30 Jun 2026 20:12:31 +0000
Message-ID: <520557.rc3501567991@nixpkgs.nixlore.dev>
In-Reply-To: <520557.rc3488168362@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.rc3488168362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3501567991
X-GitHub-Login: luytan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cardwire/package.nix b/pkgs/by-name/ca/cardwire/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [
> +      luytan
> +    ];
> +  };
> +
> +  nativeBuildInputs = [
> +    clang

cardwire uses clang to build the ebpf code. I tried removing it, but the build.rs script failed because it couldn't find clang

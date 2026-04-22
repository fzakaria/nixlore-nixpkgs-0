From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qlever: init at 0.5.46
Date: Wed, 22 Apr 2026 06:33:01 +0000
Message-ID: <512128.rc3121993528@nixpkgs.nixlore.dev>
In-Reply-To: <512128.rc3121974645@nixpkgs.nixlore.dev>
References: <512128@nixpkgs.nixlore.dev> <512128.rc3121974645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512128#discussion_r3121993528
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ql/qlever/package.nix b/pkgs/by-name/ql/qlever/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +
> +  passthru.deps = {
> +    fsst = fetchFromGitHub {
> +      owner = "cwida";
> +      repo = "fsst";
> +      rev = "b228af6356196095eaf9f8f5654b0635f969661e";
> +      hash = "sha256-XuE/nalt2HEYaII9NytUs0rCLGHOUFEclO+0h7pu4V0=";
> +    };

Yes, I'm thinking about this. But for the initial package it's not that important.

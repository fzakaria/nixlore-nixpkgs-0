From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] turingdb: init at 1.22
Date: Fri, 13 Mar 2026 06:56:37 +0000
Message-ID: <498707.rc2929444430@nixpkgs.nixlore.dev>
In-Reply-To: <498707.patch.4d2b52ef6dc1@nixpkgs.nixlore.dev>
References: <498707@nixpkgs.nixlore.dev> <498707.patch.4d2b52ef6dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498707#discussion_r2929444430
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turingdb/package.nix b/pkgs/by-name/tu/turingdb/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  nativeCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  versionCheckProgram = "turingdb";

I don't think this is required.

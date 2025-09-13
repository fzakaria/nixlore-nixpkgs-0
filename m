From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] theia-ide: init at 1.64.100
Date: Sat, 13 Sep 2025 13:29:26 +0000
Message-ID: <442375.rc2346635384@nixpkgs.nixlore.dev>
In-Reply-To: <442375.patch.c1501bf68904@nixpkgs.nixlore.dev>
References: <442375@nixpkgs.nixlore.dev> <442375.patch.c1501bf68904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442375#discussion_r2346635384
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
> @@ -0,0 +1,208 @@
> [...]
> +      cp -vr plugins $out
> +
> +      runHook postInstall
> +    '';
> +
> +    dontPatchShebangs = true;
> +
> +    outputHash = "sha256-14+V7DREcDuLJl+Z/a2BUE8jNdIPvFgNLgq5/Pz7Rzw=";

Most likely, this hash differs on darwin because natives are downloaded like a jdk and `jdtls`.

From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: build zig module
Date: Mon, 27 Apr 2026 00:10:23 +0000
Message-ID: <512390.rc3144395323@nixpkgs.nixlore.dev>
In-Reply-To: <512390.rc3143613286@nixpkgs.nixlore.dev>
References: <512390@nixpkgs.nixlore.dev> <512390.rc3143613286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512390#discussion_r3144395323
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +    nativeBuildInputs = [ zig.hook ];
> +
> +    deps = zig.fetchDeps {
> +      inherit (finalAttrs) src pname version;
> +      fetchAll = true;
> +      hash = "sha256-ghN/UMACgkFQQEr4nH5gbbJbt/+2bz6tL2bJpbw9mGE=";
> +    };

It cannot update fetchDeps. Let it update src only for now. The deps hash is updated manually or creating a manual script (if there are methods).

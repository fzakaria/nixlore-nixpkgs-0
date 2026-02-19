From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ocamlPackages.yocaml*: init at 3.0.0
Date: Thu, 19 Feb 2026 15:24:32 +0000
Message-ID: <492114.rc2828510535@nixpkgs.nixlore.dev>
In-Reply-To: <492114.patch.eb8d232d92ca@nixpkgs.nixlore.dev>
References: <492114@nixpkgs.nixlore.dev> <492114.patch.eb8d232d92ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492114#discussion_r2828510535
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/yocaml/default.nix b/pkgs/development/ocaml-modules/yocaml/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  minimalOCamlVersion = "5.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "xhtmlboi";
> +    repo = "yocaml";
> +    tag = "v" + finalAttrs.version;
> +    hash = "sha256-wuKPv9bFV2DEV5KwfZxnYavtqaCs8OO/iKI2F3qF+4w=";
> +  };

The hash seems wrong. However, you may want to use the released tarball instead: https://github.com/xhtmlboi/yocaml/releases/download/v3.0.0/yocaml-3.0.0.tbz (it includes proper version information).

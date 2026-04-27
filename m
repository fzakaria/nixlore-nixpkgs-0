From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: build zig module
Date: Mon, 27 Apr 2026 13:49:52 +0000
Message-ID: <512390.rc3147766153@nixpkgs.nixlore.dev>
In-Reply-To: <512390.rc3146481578@nixpkgs.nixlore.dev>
References: <512390@nixpkgs.nixlore.dev> <512390.rc3146481578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512390#discussion_r3147766153
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "dakra";
> +    repo = "ghostel";
> +    rev = "fdfb68f70ca6f43277ef8a0ba4103631857e4ad4";
> +    hash = "sha256-u3zUj5uUHqFEP7mjmADNB6n6n/LmGR6ne0ylalop8WI=";
> +  };
> +
> +  module = stdenv.mkDerivation (finalAttrs: {

This is common issue and we can deal with it in a following PR.

For example, `lspce` also has this issue and here is my [attempt][1] to fix it.

[1]: https://github.com/NixOS/nixpkgs/pull/334476

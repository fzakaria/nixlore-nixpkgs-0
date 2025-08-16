From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eglot-booster: init at 0-unstable-2025-07-16
Date: Sat, 16 Aug 2025 02:08:21 +0000
Message-ID: <434002.rc2280135444@nixpkgs.nixlore.dev>
In-Reply-To: <434002.patch.1b3bdd450f65@nixpkgs.nixlore.dev>
References: <434002@nixpkgs.nixlore.dev> <434002.patch.1b3bdd450f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434002#discussion_r2280135444
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-booster/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-booster/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "eglot-booster";
> +    rev = "e6daa6bcaf4aceee29c8a5a949b43eb1b89900ed";
> +    hash = "sha256-PLfaXELkdX5NZcSmR1s/kgmU16ODF8bn56nfTh9g6bs=";
> +  };
> +
> +  packageRequires = [
> +    json-rpc-server
> +    eglot

`jsonrpc` and `eglot` are Emacs builtin packages.  So we **do not have to** list them here.  Feel free to remove them.

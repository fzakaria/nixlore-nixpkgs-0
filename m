From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.eaf-git: init at 0-unstable-2025-07-10
Date: Mon, 18 Aug 2025 08:55:02 +0000
Message-ID: <434653.rc2281739348@nixpkgs.nixlore.dev>
In-Reply-To: <434653.patch.b213fd64e343@nixpkgs.nixlore.dev>
References: <434653@nixpkgs.nixlore.dev> <434653.patch.b213fd64e343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434653#discussion_r2281739348
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-git/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-git/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    eafOtherDeps = [
> +      delta
> +      ripgrep
> +    ];
> +  };
> +
> +  meta = {
> +    description = "EAF Git is git client application";

I think we should not mention "EAF Git" in the description.

https://github.com/NixOS/nixpkgs/blob/e8431b12fe31a5a404b02f5324ee2fb7d49de20d/pkgs/README.md?plain=1#L494-L495

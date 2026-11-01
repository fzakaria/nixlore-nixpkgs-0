From: "itzTheMeow" <itzTheMeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docmost: init at 0.97.0
Date: Sun, 01 Nov 2026 06:01:07 +0000
Message-ID: <580800.rc4434588504@nixpkgs.nixlore.dev>
In-Reply-To: <580800.patch.b55f80792b04@nixpkgs.nixlore.dev>
References: <580800@nixpkgs.nixlore.dev> <580800.patch.b55f80792b04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580800#discussion_r4434588504
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docmost/package.nix b/pkgs/by-name/do/docmost/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    owner = "docmost";
> +    repo = "docmost";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-dLueq/8dmhjQnvsPsCmsmnll32JIOI5+sOFhFh19J+Y=";
> +  };
> +  postPatch = ''
> +    substituteInPlace pnpm-workspace.yaml pnpm-lock.yaml \
> +      --replace-fail "patchedDependencies:" "patchedDependencies:"

this seems redundant since youre replacing `patchedDependencies:` with the same string

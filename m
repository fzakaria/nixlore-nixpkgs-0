From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sun, 19 Apr 2026 02:09:51 +0000
Message-ID: <506150.rc3106158364@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3102722337@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3102722337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3106158364
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  {
> +    doInstallCheck = true;
> +    nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +    # for nixpkgs-vet
> +    strictDeps = true;
> +    __structuredAttrs = true;
> +  }

> Why are these needed?

CI (nixpkgs-vet) requires it

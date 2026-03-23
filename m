From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seconlay: init at 0-unstable-2026-03-30
Date: Mon, 23 Mar 2026 16:53:47 +0000
Message-ID: <502716.rc2976301215@nixpkgs.nixlore.dev>
In-Reply-To: <502716.r3993163784@nixpkgs.nixlore.dev>
References: <502716@nixpkgs.nixlore.dev> <502716.r3993163784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502716#discussion_r2976301215
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scl-management/package.nix b/pkgs/by-name/sc/scl-management/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  doCheck = true;
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version=branch" ];
> +  };
> +
> +  meta = {
> +    description = "The Separation Control Layer is a minimal IaaS system with strong tenant seperation & small TCB.";

Nixpkgs `meta.description` is typically kept short and plain: avoid `&` (use `and`) and avoid a trailing period. Consider adjusting the description string accordingly after fixing the typo.
```suggestion
    description = "Minimal IaaS system with strong tenant separation and small TCB";
```

From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radar: init at 1.20.2
Date: Wed, 17 Jun 2026 19:57:01 +0000
Message-ID: <531629.rc3431064511@nixpkgs.nixlore.dev>
In-Reply-To: <531629.patch.db5d4f4dceec@nixpkgs.nixlore.dev>
References: <531629@nixpkgs.nixlore.dev> <531629.patch.db5d4f4dceec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531629#discussion_r3431064511
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radar/package.nix b/pkgs/by-name/ra/radar/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Local-first Kubernetes visibility: topology, event timeline, and service traffic";
> +    mainProgram = "kubectl-radar";
> +    homepage = "https://github.com/skyhook-io/radar";
> +    changelog = "https://github.com/skyhook-io/radar/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/skyhook-io/radar/releases/tag/${finalAttrs.src.tag}";
```

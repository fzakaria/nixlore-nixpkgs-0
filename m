From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipperposition: init at 2.1-unstable-2024-02-08
Date: Fri, 06 Feb 2026 11:43:51 +0000
Message-ID: <476874.rc2773733648@nixpkgs.nixlore.dev>
In-Reply-To: <476874.patch.dbc4a70daa7e@nixpkgs.nixlore.dev>
References: <476874@nixpkgs.nixlore.dev> <476874.patch.dbc4a70daa7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476874#discussion_r2773733648
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zipperposition/package.nix b/pkgs/by-name/zi/zipperposition/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Superposition prover for full first order logic";
> +    homepage = "https://github.com/sneeuwballen/zipperposition";
> +    license = lib.licenses.bsd2;
> +    maintainers = [ lib.maintainers.DieracDelta ];
> +    mainProgram = "zipperposition";

```suggestion
    mainProgram = "zipperposition";
    platforms = lib.platforms.all;
```
As far as I understand without `meta.platforms`, Hydra doesn't build the package.

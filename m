From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuwaita-icon-theme: init at unstable-2025-12-04
Date: Fri, 26 Dec 2025 09:37:31 +0000
Message-ID: <474120.rc2647916799@nixpkgs.nixlore.dev>
In-Reply-To: <474120.patch.7d2273a07719@nixpkgs.nixlore.dev>
References: <474120@nixpkgs.nixlore.dev> <474120.patch.7d2273a07719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474120#discussion_r2647916799
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neuwaita-icon-theme/package.nix b/pkgs/by-name/ne/neuwaita-icon-theme/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    description = "A different take on adwaita theme.";

```suggestion
    description = "Different take on adwaita theme";
```

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] talm: init at 0.22.1
Date: Thu, 19 Feb 2026 20:54:33 +0000
Message-ID: <488273.rc2830117205@nixpkgs.nixlore.dev>
In-Reply-To: <488273.patch.48514a537358@nixpkgs.nixlore.dev>
References: <488273@nixpkgs.nixlore.dev> <488273.patch.48514a537358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488273#discussion_r2830117205
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talm/package.nix b/pkgs/by-name/ta/talm/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      --zsh <($out/bin/talm completion zsh)
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Manage Talos Linux the GitOps way";
> +    homepage = "https://github.com/cozystack/talm";

```suggestion
    homepage = "https://github.com/cozystack/talm";
    changelog = "https://github.com/cozystack/talm/releases/tag/${finalAttrs.src.tag}";
```

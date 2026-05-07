From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hk: init at 1.48.0
Date: Thu, 07 May 2026 00:27:53 +0000
Message-ID: <503171.rc3198290552@nixpkgs.nixlore.dev>
In-Reply-To: <503171.patch.455746e2d4f7@nixpkgs.nixlore.dev>
References: <503171@nixpkgs.nixlore.dev> <503171.patch.455746e2d4f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503171#discussion_r3198290552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hk/hk/package.nix b/pkgs/by-name/hk/hk/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +      --fish <($out/bin/hk completion fish) \
> +      --zsh <($out/bin/hk completion zsh)
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A tool for managing git hooks";

```suggestion
    description = "Tool for managing git hooks";
```

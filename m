From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cooklang-chef: init at version 0.10.2
Date: Sat, 15 Nov 2025 05:56:06 +0000
Message-ID: <460760.rc2529618969@nixpkgs.nixlore.dev>
In-Reply-To: <460760.patch.42125cb264e2@nixpkgs.nixlore.dev>
References: <460760@nixpkgs.nixlore.dev> <460760.patch.42125cb264e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460760#discussion_r2529618969
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cooklang-chef/package.nix b/pkgs/by-name/co/cooklang-chef/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    done
> +  '';
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  meta = {
> +    homepage = "https://github.com/Zheoni/cooklang-chef";
> +    description = "A CLI to manage cooklang recipes with extensions";

```suggestion
    description = "CLI to manage cooklang recipes with extensions";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

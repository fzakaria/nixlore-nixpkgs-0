From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control-headless: init at 1.30.3
Date: Mon, 25 May 2026 21:38:08 +0000
Message-ID: <522225.rc3300044727@nixpkgs.nixlore.dev>
In-Reply-To: <522225.patch.0eaee353c729@nixpkgs.nixlore.dev>
References: <522225@nixpkgs.nixlore.dev> <522225.patch.0eaee353c729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522225#discussion_r3300044727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-stage-control-headless/package.nix b/pkgs/by-name/op/open-stage-control-headless/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  dontBuild = true;
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/lib/open-stage-control"
> +    cp -r ${finalAttrs.src}/* "$out/lib/open-stage-control/"

```suggestion
    cp -r ./* "$out/lib/open-stage-control/"
```
Otherwise patches do not apply

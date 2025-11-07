From: "kantord" <kantord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headson: init at 0.17.1
Date: Fri, 07 Nov 2025 07:54:28 +0000
Message-ID: <457950.rc2502022781@nixpkgs.nixlore.dev>
In-Reply-To: <457950.patch.2ff05e71b2a3@nixpkgs.nixlore.dev>
References: <457950@nixpkgs.nixlore.dev> <457950.patch.2ff05e71b2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457950#discussion_r2502022781
X-GitHub-Login: kantord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headson/package.nix b/pkgs/by-name/he/headson/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "`head`/`tail` for structured data";
> +    longDescription = ''
> +      Structure‑aware `heal`/tail` for JSON and YAML.  Get a compact

```suggestion
      Structure‑aware `head`/tail` for JSON and YAML.  Get a compact
```

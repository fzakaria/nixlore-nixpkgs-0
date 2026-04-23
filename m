From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brief: init at 0.6.0
Date: Thu, 23 Apr 2026 02:37:09 +0000
Message-ID: <512496.rc3128010409@nixpkgs.nixlore.dev>
In-Reply-To: <512496.patch.774db8da01df@nixpkgs.nixlore.dev>
References: <512496@nixpkgs.nixlore.dev> <512496.patch.774db8da01df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512496#discussion_r3128010409
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brief/package.nix b/pkgs/by-name/br/brief/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  __structuredAttrs = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "CLI tool that detects a software project's toolchain, configuration, and conventions";
> +    homepage = "https://github.com/git-pkgs/brief";

```suggestion
    homepage = "https://github.com/git-pkgs/brief";
    changelog = "https://github.com/git-pkgs/brief/releases/tag/v${finalAttrs.version}";
```
consider adding the changelog

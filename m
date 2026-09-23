From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-c8y-cli: init at 2.56.0
Date: Wed, 23 Sep 2026 11:34:38 +0000
Message-ID: <560884.rc4081960391@nixpkgs.nixlore.dev>
In-Reply-To: <560884.patch.8a8caca6b617@nixpkgs.nixlore.dev>
References: <560884@nixpkgs.nixlore.dev> <560884.patch.8a8caca6b617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560884#discussion_r4081960391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-c8y-cli/package.nix b/pkgs/by-name/go/go-c8y-cli/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  versionCheckKeepEnvironment = [ "HOME" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Cumulocity IoT command line tool";
> +    homepage = "https://goc8ycli.netlify.app/";
> +    changelog = "https://github.com/reubenmiller/go-c8y-cli/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/reubenmiller/go-c8y-cli/releases/tag/${finalAttrs.src.tag}";
```

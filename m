From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slinktool: init at 4.5.0
Date: Mon, 06 Apr 2026 15:47:30 +0000
Message-ID: <476795.rc3040294283@nixpkgs.nixlore.dev>
In-Reply-To: <476795.patch.262fd5ca58e7@nixpkgs.nixlore.dev>
References: <476795@nixpkgs.nixlore.dev> <476795.patch.262fd5ca58e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476795#discussion_r3040294283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slinktool/package.nix b/pkgs/by-name/sl/slinktool/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "SeedLink client for data stream inspection, data collection and server testing";
> +    homepage = "https://github.com/EarthScope/slinktool";
> +    changelog = "https://github.com/EarthScope/slinktool/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/EarthScope/slinktool/releases/tag/${finalAttrs.src.tag}";
```

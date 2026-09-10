From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zitadel: 2.71.7 -> 4.20.3, zitadel-login: init at 4.20.3, protoc-gen-js: 3.21.4 -> 4.0.2
Date: Thu, 10 Sep 2026 13:50:07 +0000
Message-ID: <561044.rc3979760359@nixpkgs.nixlore.dev>
In-Reply-To: <561044.patch.b8fa479ce233@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev> <561044.patch.b8fa479ce233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044#discussion_r3979760359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zitadel-login/package.nix b/pkgs/by-name/zi/zitadel-login/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Login UI (v2) for the ZITADEL identity and access management platform";
> +    homepage = "https://zitadel.com/";
> +    downloadPage = "https://github.com/zitadel/zitadel/releases";
> +    # AGPL-3.0-only since the v3.0.0 relicensing (LICENSING.md).

```suggestion
```

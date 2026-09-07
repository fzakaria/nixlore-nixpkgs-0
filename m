From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.google-play-scraper: init at 1.2.7, python3Packages.shelljob: init at 0.6.3, python3Packages.apksigtool: init at 0.1.0, python3Packages.httptools: init at 5.0.0, python3Packages.libsast: init at 3.1.8, mobsf: init at 4.5.2
Date: Mon, 07 Sep 2026 18:33:42 +0000
Message-ID: <435936.rc3951995180@nixpkgs.nixlore.dev>
In-Reply-To: <435936.patch.bc9fb2599035@nixpkgs.nixlore.dev>
References: <435936@nixpkgs.nixlore.dev> <435936.patch.bc9fb2599035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435936#discussion_r3951995180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apksigcopier/default.nix b/pkgs/development/python-modules/apksigcopier/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  dependencies = [ click ];
> +
> +  postBuild = ''
> +    make ${finalAttrs.pname}.1
> +  '';
> +
> +  postInstall = ''
> +    installManPage ${finalAttrs.pname}.1

```suggestion
    installManPage apksigcopier.1
```

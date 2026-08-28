From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ttconv, ttconv: init at 1.2.2
Date: Fri, 28 Aug 2026 00:12:07 +0000
Message-ID: <544004.rc3876826018@nixpkgs.nixlore.dev>
In-Reply-To: <544004.patch.619132a43cd9@nixpkgs.nixlore.dev>
References: <544004@nixpkgs.nixlore.dev> <544004.patch.619132a43cd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544004#discussion_r3876826018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ttconv/default.nix b/pkgs/development/python-modules/ttconv/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pythonImportsCheck = [ "ttconv" ];
> +
> +  # No version is embedded, but we still check if the executable can run
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    $out/bin/$NIX_MAIN_PROGRAM -h

```suggestion
    $out/bin/ttconv -h
```

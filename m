From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wheelwizard: init at 2.3.3
Date: Sun, 02 Nov 2025 17:02:45 +0000
Message-ID: <451649.rc2484908646@nixpkgs.nixlore.dev>
In-Reply-To: <451649.patch.fedf6ea39740@nixpkgs.nixlore.dev>
References: <451649@nixpkgs.nixlore.dev> <451649.patch.fedf6ea39740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451649#discussion_r2484908646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/wheelwizard/package.nix b/pkgs/by-name/wh/wheelwizard/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/wheelwizard
> +
> +    mkdir -p $out/bin
> +
> +    cp -r WheelWizard/bin/Release/net8.0/* $out/lib/wheelwizard/
> +

```suggestion
    mkdir -p $out/bin $out/lib/wheelwizard
    cp -r WheelWizard/bin/Release/net8.0/* $out/lib/wheelwizard/
```
just a nit :)

From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rusk: init at 0.7.3
Date: Wed, 22 Jul 2026 00:22:11 +0000
Message-ID: <434586.rc3626568667@nixpkgs.nixlore.dev>
In-Reply-To: <434586.patch.0c593116bce7@nixpkgs.nixlore.dev>
References: <434586@nixpkgs.nixlore.dev> <434586.patch.0c593116bce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434586#discussion_r3626568667
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rusk/package.nix b/pkgs/by-name/ru/rusk/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  doCheck = false; # FIXME: https://github.com/tagirov/rusk/issues/8
> +

```suggestion
```
The issue has been deleted, but whatever it was, I'm not getting it on my machine.

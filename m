From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vm-curator: init at 1.4.0
Date: Thu, 20 Aug 2026 12:43:45 +0000
Message-ID: <554657.rc3821645140@nixpkgs.nixlore.dev>
In-Reply-To: <554657.patch.3bf7739b00c9@nixpkgs.nixlore.dev>
References: <554657@nixpkgs.nixlore.dev> <554657.patch.3bf7739b00c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554657#discussion_r3821645140
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vm-curator/package.nix b/pkgs/by-name/vm/vm-curator/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ udev ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  strictDeps = true;

```suggestion
```
this is the default in `buildRustPackage`

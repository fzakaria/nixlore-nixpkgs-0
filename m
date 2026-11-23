From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midicomp: init at 0.2.0
Date: Mon, 23 Nov 2026 16:57:21 +0000
Message-ID: <592184.rc4669043999@nixpkgs.nixlore.dev>
In-Reply-To: <592184.patch.6d128fef8177@nixpkgs.nixlore.dev>
References: <592184@nixpkgs.nixlore.dev> <592184.patch.6d128fef8177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592184#discussion_r4669043999
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/midicomp/package.nix b/pkgs/by-name/mi/midicomp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  doCheck = true;
> +

```suggestion
	doInstallCheck = true;
	nativeInstallCheckInputs = [ versionCheckHook ];	
	
	passthru.updateScript = nix-update-script { };
```

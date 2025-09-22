From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irtt: init at 0.9.1
Date: Mon, 22 Sep 2025 01:18:24 +0000
Message-ID: <440150.rc2366494842@nixpkgs.nixlore.dev>
In-Reply-To: <440150.patch.1e9b76630ab9@nixpkgs.nixlore.dev>
References: <440150@nixpkgs.nixlore.dev> <440150.patch.1e9b76630ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440150#discussion_r2366494842
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/irtt/package.nix b/pkgs/by-name/ir/irtt/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "heistp";
> +    repo = "irtt";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-b0Od/KWV408PP/rPtqMr+lTyPXlxigLEU2/by6gjfxg=";
> +  };
> +
> +  vendorHash = "sha256-Mxdvb1d44dag1/jKjSVAzqYBed/lylyamgwQwj9THl4=";
> +

```nix
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "version";
  doInstallCheck = true;
```

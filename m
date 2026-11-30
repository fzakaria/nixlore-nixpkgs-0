From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Mon, 30 Nov 2026 03:42:39 +0000
Message-ID: <491124.rc4734761372@nixpkgs.nixlore.dev>
In-Reply-To: <491124.patch.e5a7a5bb4224@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev> <491124.patch.e5a7a5bb4224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#discussion_r4734761372
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +  '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +
> +  passthru.update-script = nix-update-script { };

```suggestion
  passthru.updateScript = nix-update-script { };
```

:)

(Fixed in #595348)

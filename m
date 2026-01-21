From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lepton-jpeg-util: init at 0.5.3
Date: Wed, 21 Jan 2026 07:29:07 +0000
Message-ID: <480570.rc2711303645@nixpkgs.nixlore.dev>
In-Reply-To: <480570.patch.0d007765c655@nixpkgs.nixlore.dev>
References: <480570@nixpkgs.nixlore.dev> <480570.patch.0d007765c655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480570#discussion_r2711303645
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lepton-jpeg-util/package.nix b/pkgs/by-name/le/lepton-jpeg-util/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Port of DropBox Lepton compression to Rust";

```suggestion
    description = "Port of DropBox Lepton compression to Rust";
    changelog = "https://github.com/microsoft/lepton_jpeg_rust/releases/tag/v${finalAttrs.version}"
```

It might be good to link a changelog for automatic updates :)

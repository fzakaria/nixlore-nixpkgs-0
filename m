From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tronbyt-server: init at 2.2.3
Date: Mon, 11 May 2026 14:12:52 +0000
Message-ID: <500765.rc3219579937@nixpkgs.nixlore.dev>
In-Reply-To: <500765.patch.b2b2191e4019@nixpkgs.nixlore.dev>
References: <500765@nixpkgs.nixlore.dev> <500765.patch.b2b2191e4019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500765#discussion_r3219579937
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tronbyt-server/package.nix b/pkgs/by-name/tr/tronbyt-server/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-uAOwI553F3YzJk7rwoZec/F2kD29kvcL5t44eORyFJw=";
> +  };
> +  vendorHash = "sha256-+/JPI6RqxfSbR9SIQuEvMMc2k8gSVZvMIlU/MnC2WmA=";
> +
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = "Tronbyt server -- an alternate self hosted server for Tidbyt compatible devices";

```suggestion
    description = "Alternate self hosted server for Tidbyt compatible devices";
```

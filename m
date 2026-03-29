From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kasane: init at 0.6.0
Date: Sun, 29 Mar 2026 06:40:56 +0000
Message-ID: <504588.rc3005797388@nixpkgs.nixlore.dev>
In-Reply-To: <504588.patch.c929ad77b83c@nixpkgs.nixlore.dev>
References: <504588@nixpkgs.nixlore.dev> <504588.patch.c929ad77b83c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588#discussion_r3005797388
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kasane/package.nix b/pkgs/by-name/ka/kasane/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    description = "Alternative frontend for the Kakoune text editor";
> +    homepage = "https://github.com/Yus314/kasane";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +    ];
> +    changelog = "https://github.com/Yus314/kasane/releases/tag/v${finalAttrs.version}";
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

```suggestion
```

`buildRustPackage` already handles this.

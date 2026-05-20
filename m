From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] depthcharge-tools: init at 0.6.4
Date: Wed, 20 May 2026 08:05:46 +0000
Message-ID: <518867.rc3272222598@nixpkgs.nixlore.dev>
In-Reply-To: <518867.patch.273396819536@nixpkgs.nixlore.dev>
References: <518867@nixpkgs.nixlore.dev> <518867.patch.273396819536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518867#discussion_r3272222598
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthcharge-tools/package.nix b/pkgs/by-name/de/depthcharge-tools/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "Tools to manage the Chrome OS bootloader.";

```suggestion
    description = "Tools to manage the Chrome OS bootloader";
```

See https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

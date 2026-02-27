From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diskonaut-ng: init at 0.13.2
Date: Fri, 27 Feb 2026 21:15:35 +0000
Message-ID: <465532.rc2866238523@nixpkgs.nixlore.dev>
In-Reply-To: <465532.patch.aedfc6e5ae39@nixpkgs.nixlore.dev>
References: <465532@nixpkgs.nixlore.dev> <465532.patch.aedfc6e5ae39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465532#discussion_r2866238523
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diskonaut-ng/package.nix b/pkgs/by-name/di/diskonaut-ng/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  # 1 passed; 44 failed https://hydra.nixos.org/build/148943783/nixlog/1
> +  doCheck = !stdenv.hostPlatform.isDarwin;
> +
> +  passthrough.updateScript = nix-update.script {};
> +
> +  meta = {
> +    description = "Terminal disk space navigator";
> +    homepage = "https://github.com/neunenak/diskonaut";

```suggestion
    homepage = "https://github.com/neunenak/diskonaut";
    changelog = "https://github.com/neunenak/diskonaut/releases/tag/${finalAttrs.version}";
```

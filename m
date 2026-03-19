From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add rust-based minecraft proxies
Date: Thu, 19 Mar 2026 07:41:53 +0000
Message-ID: <501025.rc2958359902@nixpkgs.nixlore.dev>
In-Reply-To: <501025.patch.16804ddb58ef@nixpkgs.nixlore.dev>
References: <501025@nixpkgs.nixlore.dev> <501025.patch.16804ddb58ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501025#discussion_r2958359902
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/infrarust/package.nix b/pkgs/by-name/in/infrarust/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  cargoHash = "sha256-a210tGEkDpleXrjtGv9YU/z/2K5Q9Tj80aMfUK4fbdA=";
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "High-Performance Minecraft Reverse Proxy in Rust";
> +    homepage = "https://github.com/shadowner/infrarust";
> +    changelog = "https://github.com/Shadowner/Infrarust/releases/tag/${finalAttrs.version}";
> +    license = with lib.licenses; [ agpl3Only ];

```suggestion
    license = lib.licenses.agpl3Only;
```
Since this project only have one license, this is preferred.

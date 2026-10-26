From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tork: init at 0.5.0
Date: Mon, 26 Oct 2026 23:43:18 +0000
Message-ID: <540992.rc4383693191@nixpkgs.nixlore.dev>
In-Reply-To: <540992.patch.b4aa41f868d8@nixpkgs.nixlore.dev>
References: <540992@nixpkgs.nixlore.dev> <540992.patch.b4aa41f868d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540992#discussion_r4383693191
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tork/package.nix b/pkgs/by-name/to/tork/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Terminal torrent search and download client";
> +    homepage = "https://github.com/melqtx/tork";
> +    changelog = "https://github.com/melqtx/tork/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/melqtx/tork/releases/tag/${finalAttrs.src.tag}";
```

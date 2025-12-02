From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] downkyi: init at 1.0.23
Date: Tue, 02 Dec 2025 13:01:30 +0000
Message-ID: <460221.rc2581078893@nixpkgs.nixlore.dev>
In-Reply-To: <460221.patch.a309bdc25c11@nixpkgs.nixlore.dev>
References: <460221@nixpkgs.nixlore.dev> <460221.patch.a309bdc25c11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460221#discussion_r2581078893
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/downkyi/package.nix b/pkgs/by-name/do/downkyi/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  };
> +
> +  src =
> +    passthru.sources.${stdenvNoCC.hostPlatform.system}
> +      or (throw "unsupported system ${stdenvNoCC.hostPlatform.system}");
> +
> +  meta = {
> +    description = "Bilibili video download tool, supports batch downloads, 8K, HDR, Dolby Vision, and provides a toolbox (audio and video extraction, watermark removal, etc.).";

```
 sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```

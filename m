From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nuvio-desktop: init at 0.1.39-alpha, nuvio-engine: init at 0.1.7
Date: Fri, 16 Oct 2026 11:57:28 +0000
Message-ID: <543092.rc4294398541@nixpkgs.nixlore.dev>
In-Reply-To: <543092.patch.ab9e181c441b@nixpkgs.nixlore.dev>
References: <543092@nixpkgs.nixlore.dev> <543092.patch.ab9e181c441b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543092#discussion_r4294398541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuvio-engine/package.nix b/pkgs/by-name/nu/nuvio-engine/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    inherit libtorrent-src;
> +    updateScript = ./update.sh;
> +  };
> +
> +  meta = {
> +    description = "Cross-platform torrent streaming engine";
> +    homepage = "https://github.com/NuvioMedia/nuvio-engine";
> +    changelog = "https://github.com/NuvioMedia/nuvio-engine/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/NuvioMedia/nuvio-engine/releases/tag/${finalAttrs.src.tag}";
```

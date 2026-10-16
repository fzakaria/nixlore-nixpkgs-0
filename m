From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nuvio-desktop: init at 0.1.39-alpha, nuvio-engine: init at 0.1.7
Date: Fri, 16 Oct 2026 11:56:39 +0000
Message-ID: <543092.rc4294392392@nixpkgs.nixlore.dev>
In-Reply-To: <543092.patch.d883bd687c80@nixpkgs.nixlore.dev>
References: <543092@nixpkgs.nixlore.dev> <543092.patch.d883bd687c80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543092#discussion_r4294392392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuvio-desktop/package.nix b/pkgs/by-name/nu/nuvio-desktop/package.nix
> @@ -0,0 +1,207 @@
> [...]
> +    longDescription = ''
> +      A free, open-source media app for your phone, your desktop, and the TV you already own.
> +
> +      Bring your own sources. Nuvio turns them into a library with artwork, ratings, subtitles, and your place saved on every screen.
> +    '';
> +    homepage = "https://nuvio.tv";
> +    downloadPage = "https://github.com/NuvioMedia/NuvioDesktop/releases";
> +    changelog = "https://github.com/NuvioMedia/NuvioDesktop/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/NuvioMedia/NuvioDesktop/releases/tag/${finalAttrs.src.tag}";
```

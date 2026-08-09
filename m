From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podcast-dl: init at 12.1.8
Date: Sun, 09 Aug 2026 11:29:57 +0000
Message-ID: <550725.rc3743624824@nixpkgs.nixlore.dev>
In-Reply-To: <550725.patch.658dbb797513@nixpkgs.nixlore.dev>
References: <550725@nixpkgs.nixlore.dev> <550725.patch.658dbb797513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550725#discussion_r3743624824
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809112957.L1R_aQb4ZT4aQZXGxlXLy-VxieyTqhSq0OMO1EOod3k@z>

> diff --git a/pkgs/by-name/po/podcast-dl/package.nix b/pkgs/by-name/po/podcast-dl/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  dontNpmBuild = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A CLI for downloading podcasts";
> +    homepage = "https://github.com/lightpohl/podcast-dl";
> +    changelog = "https://github.com/lightpohl/podcast-dl/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/lightpohl/podcast-dl/releases/tag/${finalAttrs.src.tag}";
```
nitpick

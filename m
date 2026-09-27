From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuvio: init at 0.1.25-alpha
Date: Sun, 27 Sep 2026 14:31:56 +0000
Message-ID: <563138.rc4115712875@nixpkgs.nixlore.dev>
In-Reply-To: <563138.patch.6c250f6d7f39@nixpkgs.nixlore.dev>
References: <563138@nixpkgs.nixlore.dev> <563138.patch.6c250f6d7f39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563138#discussion_r4115712875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuvio/package.nix b/pkgs/by-name/nu/nuvio/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +    ${lib.getExe nix-update} nuvio
> +    $(nix-build -A nuvio.mitmCache.updateScript)
> +  '';
> +
> +  meta = {
> +    description = "Open-source media client for browsing metadata and playing user-provided streams";
> +    homepage = "https://github.com/NuvioMedia/NuvioDesktop";
> +    changelog = "https://github.com/NuvioMedia/NuvioDesktop/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/NuvioMedia/NuvioDesktop/releases/tag/${finalAttrs.src.tag}";
```

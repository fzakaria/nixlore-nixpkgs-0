From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopodder: init at 1.2.1
Date: Thu, 02 Jul 2026 20:20:08 +0000
Message-ID: <537614.rc3515896445@nixpkgs.nixlore.dev>
In-Reply-To: <537614.patch.94b29b15e747@nixpkgs.nixlore.dev>
References: <537614@nixpkgs.nixlore.dev> <537614.patch.94b29b15e747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537614#discussion_r3515896445
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopodder/package.nix b/pkgs/by-name/go/gopodder/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "v";
> +  };
> +
> +  meta = {
> +    description = "Self-hostable podcast synchronization server compatible with the gPodder API";
> +    homepage = "https://github.com/cbrgm/gopodder";

```suggestion
    homepage = "https://github.com/cbrgm/gopodder";
    changelog = "https://github.com/cbrgm/gopodder/releases/tag/${finalAttrs.src.tag}";
```

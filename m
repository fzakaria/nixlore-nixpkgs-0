From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mc-monitor: init at 0.18.1
Date: Sat, 03 Oct 2026 16:27:52 +0000
Message-ID: <566525.rc4173923633@nixpkgs.nixlore.dev>
In-Reply-To: <566525.patch.5327ce875bf2@nixpkgs.nixlore.dev>
References: <566525@nixpkgs.nixlore.dev> <566525.patch.5327ce875bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566525#discussion_r4173923633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mc-monitor/package.nix b/pkgs/by-name/mc/mc-monitor/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Monitor status of Minecraft servers";
> +    homepage = "https://github.com/itzg/mc-monitor";
> +    changelog = "https://github.com/itzg/mc-monitor/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/itzg/mc-monitor/releases/tag/${finalAttrs.src.tag}";
```

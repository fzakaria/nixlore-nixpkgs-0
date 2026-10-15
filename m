From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixdatifier, nixdatifier-cli: init at 2.2.0
Date: Thu, 15 Oct 2026 11:37:18 +0000
Message-ID: <574161.rc4282470801@nixpkgs.nixlore.dev>
In-Reply-To: <574161.patch.3398c5c9f51d@nixpkgs.nixlore.dev>
References: <574161@nixpkgs.nixlore.dev> <574161.patch.3398c5c9f51d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574161#discussion_r4282470801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixdatifier/package.nix b/pkgs/by-name/ni/nixdatifier/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "NixOS generations, package diffs, flake updates and dev environments in a tray app, with a terminal view";
> +    homepage = "https://github.com/Muddyblack/nixdatifier";
> +    changelog = "https://github.com/Muddyblack/nixdatifier/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/Muddyblack/nixdatifier/releases/tag/${finalAttrs.src.tag}";
```

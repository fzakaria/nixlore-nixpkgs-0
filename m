From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shapez-ce: init at 0-unstable-2026-10-16
Date: Fri, 19 Jun 2026 17:36:07 +0000
Message-ID: <436202.rc3443893675@nixpkgs.nixlore.dev>
In-Reply-To: <436202.patch.fa4f071c5dc0@nixpkgs.nixlore.dev>
References: <436202@nixpkgs.nixlore.dev> <436202.patch.fa4f071c5dc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436202#discussion_r3443893675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shapez-ce/package.nix b/pkgs/by-name/sh/shapez-ce/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +  meta = {
> +    description = "Low-stakes factory building game all about the automation of shapes production";
> +    homepage = "https://shapez.io/";
> +    license = with lib.licenses; [
> +      gpl3Plus
> +
> +      # Various npm packages
> +      free

```suggestion
```
free is just a hatch wildcard. Either we are more precise or leave gpl3Plus

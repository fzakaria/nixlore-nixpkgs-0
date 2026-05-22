From: "VisualBean" <VisualBean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] critiq: init at 1.12.6
Date: Fri, 22 May 2026 21:31:49 +0000
Message-ID: <501812.rc3291306933@nixpkgs.nixlore.dev>
In-Reply-To: <501812.patch.44276b8b4feb@nixpkgs.nixlore.dev>
References: <501812@nixpkgs.nixlore.dev> <501812.patch.44276b8b4feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501812#discussion_r3291306933
X-GitHub-Login: VisualBean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/critiq/package.nix b/pkgs/by-name/cr/critiq/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  nss,
> +  stdenvNoCC,
> +  undmg,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "critiq";
> +  version = "1.9.1";

```suggestion
  version = "1.9.5";
```

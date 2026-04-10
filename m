From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kibot: init at 1.8.5
Date: Fri, 10 Apr 2026 19:02:28 +0000
Message-ID: <505852.rc3066228904@nixpkgs.nixlore.dev>
In-Reply-To: <505852.patch.32c555700401@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev> <505852.patch.32c555700401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852#discussion_r3066228904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kibot/package.nix b/pkgs/by-name/ki/kibot/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  pname = "kibot";
> +  version = "1.8.5";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "INTI-CMNB";
> +    repo = "KiBot";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

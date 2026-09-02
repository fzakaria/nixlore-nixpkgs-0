From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] y509: init at 1.15.0
Date: Wed, 02 Sep 2026 15:45:45 +0000
Message-ID: <559182.rc3915936660@nixpkgs.nixlore.dev>
In-Reply-To: <559182.patch.7683b148cf2e@nixpkgs.nixlore.dev>
References: <559182@nixpkgs.nixlore.dev> <559182.patch.7683b148cf2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559182#discussion_r3915936660
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/y5/y509/package.nix b/pkgs/by-name/y5/y509/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  nix-update-script,
> +  versionCheckHook,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "y509";
> +  version = "1.0.4";
> +

```suggestion
__structuredAttrs = true;
```
is reuqired and enforced by CI

From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdebug: init at 0.0.19
Date: Fri, 04 Sep 2026 06:04:09 +0000
Message-ID: <559748.rc3931324022@nixpkgs.nixlore.dev>
In-Reply-To: <559748.patch.5534d347db4b@nixpkgs.nixlore.dev>
References: <559748@nixpkgs.nixlore.dev> <559748.patch.5534d347db4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559748#discussion_r3931324022
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdebug/package.nix b/pkgs/by-name/cd/cdebug/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nix-update-script,
> +  versionCheckHook,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "cdebug";
> +  version = "0.0.19";
> +  __structuredAttrs = true;

```suggestion
  __structuredAttrs = true;
  strictDeps = true;
```

This is recommended as well.

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuwaita-icon-theme: init at unstable-2025-12-04
Date: Fri, 26 Dec 2025 09:38:13 +0000
Message-ID: <474120.rc2647918727@nixpkgs.nixlore.dev>
In-Reply-To: <474120.patch.7d2273a07719@nixpkgs.nixlore.dev>
References: <474120@nixpkgs.nixlore.dev> <474120.patch.7d2273a07719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474120#discussion_r2647918727
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neuwaita-icon-theme/package.nix b/pkgs/by-name/ne/neuwaita-icon-theme/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  hicolor-icon-theme,
> +  gitUpdater,
> +  color ? null,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "neuwaita-icon-theme";
> +  version = "unstable-2025-12-04";

```suggestion
  version = "0-unstable-2025-12-04";
```

also commit message

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metapac: init at 0.9.3
Date: Sun, 27 Jul 2025 02:05:47 +0000
Message-ID: <428745.rc2233594429@nixpkgs.nixlore.dev>
In-Reply-To: <428745.patch.591fc655cb60@nixpkgs.nixlore.dev>
References: <428745@nixpkgs.nixlore.dev> <428745.patch.591fc655cb60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428745#discussion_r2233594429
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metapac/package.nix b/pkgs/by-name/me/metapac/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-n+wWCgRyht3XKqka/u1WMTrPOCW2V03gW9YQunr2jrI=";
> +  };
> +
> +  cargoHash = "sha256-CThJbRt4k8nIBsSKDYKs3DlWISbkpjP+Jols215UPMw=";
> +
> +  meta = {
> +    description = "A multi-backend declarative package manager";

```suggestion
    description = "Multi-backend declarative package manager";
```

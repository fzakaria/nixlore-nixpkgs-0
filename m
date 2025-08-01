From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plutofilter: init at 0-unstable-2025-08-02
Date: Fri, 01 Aug 2025 03:52:52 +0000
Message-ID: <427946.rc2246840144@nixpkgs.nixlore.dev>
In-Reply-To: <427946.patch.57df5a70f177@nixpkgs.nixlore.dev>
References: <427946@nixpkgs.nixlore.dev> <427946.patch.57df5a70f177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427946#discussion_r2246840144
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plutofilter/package.nix b/pkgs/by-name/pl/plutofilter/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    description = "single-header, zero-allocation image filter library";
> +    homepage = "https://github.com/sammycage/plutofilter";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;
> +    pkgConfigModules = [ "plutofilter" ];
> +    maintainers = with lib.maintainers; [
> +      RossSmyth
> +    ];

```suggestion
    maintainers = with lib.maintainers; [ RossSmyth ];
```

From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rcar-flash: init at 0.1.0-unstable-2025-07-18
Date: Sat, 06 Dec 2025 23:02:41 +0000
Message-ID: <468494.rc2595646176@nixpkgs.nixlore.dev>
In-Reply-To: <468494@nixpkgs.nixlore.dev>
References: <468494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468494#discussion_r2595646176
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rcar_flash/default.nix b/pkgs/applications/misc/rcar_flash/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  # no tests implemented
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "rcar_flash" ];
> +
> +  meta = {
> +    homepage = "https://github.com/xen-troops/rcar_flash";
> +    description = "Simple command line tool to automate writing IPLs (firmware) to Renesas RCAR-based boards.";

```suggestion
    description = "Simple command line tool to automate writing IPLs (firmware) to Renesas RCAR-based boards";
```

No peroid at the end -> https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

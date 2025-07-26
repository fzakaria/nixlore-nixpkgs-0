From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] framework-led-matrix-monitor: init at 1.0.0
Date: Sat, 26 Jul 2025 15:10:32 +0000
Message-ID: <428617.rc2233029070@nixpkgs.nixlore.dev>
In-Reply-To: <428617.patch.43485b34f6e3@nixpkgs.nixlore.dev>
References: <428617@nixpkgs.nixlore.dev> <428617.patch.43485b34f6e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428617#discussion_r2233029070
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-led-matrix-monitor/package.nix b/pkgs/by-name/fr/framework-led-matrix-monitor/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      and fan speeds across the left and right LED matrix modules.
> +
> +      This package includes additional enhancements beyond the original,
> +      such as a plugin system, NixOS integration, and improved Linux support.
> +    '';
> +    homepage = "https://github.com/timoteuszelle/led-matrix";
> +    changelog = "https://github.com/timoteuszelle/led-matrix/blob/main/VERSION.md";
> +    license = lib.licenses.free; # Original upstream has no explicit license but is publicly shared

```suggestion
    license = lib.licenses.unfree; # Original upstream has no explicit license but is publicly shared
```
No license means the source is non-free

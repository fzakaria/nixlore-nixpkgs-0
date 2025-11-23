From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] framework-led-matrix-monitor: init at 2.1.3
Date: Sun, 23 Nov 2025 14:21:54 +0000
Message-ID: <464268.rc2554113353@nixpkgs.nixlore.dev>
In-Reply-To: <464268.patch.befb9737b560@nixpkgs.nixlore.dev>
References: <464268@nixpkgs.nixlore.dev> <464268.patch.befb9737b560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464268#discussion_r2554113353
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-led-matrix-monitor/package.nix b/pkgs/by-name/fr/framework-led-matrix-monitor/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      memory usage, battery status, disk I/O, network activity, temperatures,
> +      and fan speeds across the left and right LED matrix modules.
> +
> +      This package includes additional enhancements beyond the original,
> +      such as a plugin system, NixOS integration, and improved Linux support.
> +    '';
> +    homepage = "https://github.com/timoteuszelle/led-matrix";
> +    changelog = "https://github.com/timoteuszelle/led-matrix/blob/main/VERSION.md";

```suggestion
    changelog = "https://github.com/timoteuszelle/led-matrix/blob/${src.tag}/VERSION.md";
```

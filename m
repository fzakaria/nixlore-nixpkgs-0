From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmidump: init at 0-unstable-2026-03-13
Date: Wed, 23 Jul 2025 19:27:11 +0000
Message-ID: <427818.rc2226455791@nixpkgs.nixlore.dev>
In-Reply-To: <427818.patch.52f4046c1377@nixpkgs.nixlore.dev>
References: <427818@nixpkgs.nixlore.dev> <427818.patch.52f4046c1377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427818#discussion_r2226455791
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wm/wmidump/package.nix b/pkgs/by-name/wm/wmidump/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    install -D -m 755 wmidump $out/bin/wmidump
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    # Description is taken _sic erat scriptum_ from GitHub repo description,
> +    # grammar preserved.

```suggestion
```

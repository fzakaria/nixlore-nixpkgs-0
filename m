From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angle: init at 7258
Date: Fri, 01 Aug 2025 08:14:30 +0000
Message-ID: <429389.rc2247287589@nixpkgs.nixlore.dev>
In-Reply-To: <429389.rc2247234969@nixpkgs.nixlore.dev>
References: <429389@nixpkgs.nixlore.dev> <429389.rc2247234969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429389#discussion_r2247287589
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +      to seamlessly run WebGL and other OpenGL ES content by translating
> +      OpenGL ES API calls to one of the hardware-supported APIs available
> +      for that platform.
> +    '';
> +    homepage = "https://angleproject.org";
> +    maintainers = with lib.maintainers; [ jess ];
> +    license = lib.licenses.bsd3;
> +    platforms = lib.platforms.linux;

Agreed

```suggestion
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
```

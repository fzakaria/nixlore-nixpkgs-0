From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angle: init at 7258
Date: Thu, 31 Jul 2025 05:47:37 +0000
Message-ID: <429389.rc2244408279@nixpkgs.nixlore.dev>
In-Reply-To: <429389.patch.e77bf38e5f9e@nixpkgs.nixlore.dev>
References: <429389@nixpkgs.nixlore.dev> <429389.patch.e77bf38e5f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429389#discussion_r2244408279
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +    }
> +    Cflags: -I''${includedir}
> +    EOF
> +
> +  '';
> +
> +  meta = {
> +    description = "A conformant OpenGL ES implementation for Windows, Mac, Linux, iOS and Android.";

```suggestion
    description = "Conformant OpenGL ES implementation for Windows, Mac, Linux, iOS and Android.";
```

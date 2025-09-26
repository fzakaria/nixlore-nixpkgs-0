From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drgn: init at v0.0.32
Date: Fri, 26 Sep 2025 09:20:32 +0000
Message-ID: <446138.rc2381577660@nixpkgs.nixlore.dev>
In-Reply-To: <446138.patch.0a6aac5d568e@nixpkgs.nixlore.dev>
References: <446138@nixpkgs.nixlore.dev> <446138.patch.0a6aac5d568e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446138#discussion_r2381577660
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drgn/package.nix b/pkgs/by-name/dr/drgn/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    longDescription = ''
> +      drgn (pronounced “dragon”) is a debugger with an emphasis on programmability.
> +      drgn exposes the types and variables in a program for easy, expressive
> +      scripting in Python.
> +    '';
> +    homepage = "https://github.com/osandov/drgn";
> +    changelog = "https://github.com/osandov/drgn/releases/tag/v${version}";
> +    license = licenses.lgpl21Plus;

```suggestion
    license = lib.licenses.lgpl21Plus;
```

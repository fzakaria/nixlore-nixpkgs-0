From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findimagedupes: re-add at 2.20.1
Date: Tue, 11 Nov 2025 00:29:01 +0000
Message-ID: <459877.rc2512412338@nixpkgs.nixlore.dev>
In-Reply-To: <459877.patch.79f5ae037d6d@nixpkgs.nixlore.dev>
References: <459877@nixpkgs.nixlore.dev> <459877.patch.79f5ae037d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459877#discussion_r2512412338
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/findimagedupes/package.nix b/pkgs/by-name/fi/findimagedupes/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +        ]
> +      }"
> +  '';
> +
> +  meta = {
> +    homepage = "http://www.jhnc.org/findimagedupes/";
> +    description = "Finds visually similar or duplicate images";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```

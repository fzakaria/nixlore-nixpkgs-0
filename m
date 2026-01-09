From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: init at 1.5.314
Date: Fri, 09 Jan 2026 11:08:18 +0000
Message-ID: <477797.rc2675779629@nixpkgs.nixlore.dev>
In-Reply-To: <477797.patch.2becf50c5f40@nixpkgs.nixlore.dev>
References: <477797@nixpkgs.nixlore.dev> <477797.patch.2becf50c5f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477797#discussion_r2675779629
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen-vlsi/package.nix b/pkgs/by-name/ne/netgen-vlsi/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +        ]
> +      }:$out/lib/netgen/tcl"
> +  '';
> +
> +  meta = {
> +    description = "LVS tool for VLSI circuit netlists";
> +    homepage = "http://opencircuitdesign.com/netgen/";
> +    license = lib.licenses.gpl2Plus;

See [License](https://github.com/RTimothyEdwards/netgen?tab=License-1-ov-file#readme)

```suggestion
    license = lib.licenses.gpl1Only;
```

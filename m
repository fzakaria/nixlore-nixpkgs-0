From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: init at 1.5.314
Date: Fri, 09 Jan 2026 11:18:49 +0000
Message-ID: <477797.rc2675809640@nixpkgs.nixlore.dev>
In-Reply-To: <477797.rc2675779629@nixpkgs.nixlore.dev>
References: <477797@nixpkgs.nixlore.dev> <477797.rc2675779629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477797#discussion_r2675809640
X-GitHub-Login: donn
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

The files do mention:

```
This program is free software; you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation (any version).
```

but the whole thing is a bit ambiguous, so I think gpl1Only may be for the best.

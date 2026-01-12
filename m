From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: init at 1.5.314
Date: Mon, 12 Jan 2026 04:58:45 +0000
Message-ID: <477797.rc2680873972@nixpkgs.nixlore.dev>
In-Reply-To: <477797.rc2675771863@nixpkgs.nixlore.dev>
References: <477797@nixpkgs.nixlore.dev> <477797.rc2675771863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477797#discussion_r2680873972
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen-vlsi/package.nix b/pkgs/by-name/ne/netgen-vlsi/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +          libX11
> +        ]
> +      }:$out/lib/netgen/tcl"
> +  '';
> +
> +  meta = {
> +    description = "LVS tool for VLSI circuit netlists";
> +    homepage = "http://opencircuitdesign.com/netgen/";

Doesn't work for me 

```
curl -v http://opencircuitdesign.com/netgen
* Host opencircuitdesign.com:80 was resolved.
* IPv6: (none)
* IPv4: 69.251.37.208
*   Trying 69.251.37.208:80...
* connect to 69.251.37.208 port 80 from 192.168.177.10 port 52390 failed: No route to host
* Failed to connect to opencircuitdesign.com port 80 after 1166 ms: Could not connect to server
* closing connection #0
curl: (7) Failed to connect to opencircuitdesign.com port 80 after 1166 ms: Could not connect to server
```

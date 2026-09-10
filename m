From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add upmpdcli (and dependencies)
Date: Thu, 10 Sep 2026 15:30:24 +0000
Message-ID: <438210.rc3980742743@nixpkgs.nixlore.dev>
In-Reply-To: <438210.patch.cee868ffe114@nixpkgs.nixlore.dev>
References: <438210@nixpkgs.nixlore.dev> <438210.patch.cee868ffe114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438210#discussion_r3980742743
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnpupnp/package.nix b/pkgs/by-name/li/libnpupnp/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +      The Linux SDK for UPnP Devices (libupnp) provides developers
> +      with an API and open source code for building control points,
> +      devices, and bridges that are compliant with Version 1.0 of the
> +      UPnP Device Architecture Specification.
> +    '';
> +
> +    license = "BSD-style";

since you've submitted the first commit of the PR, there has been an effort to exclusively use "lib.licenses.XXX" so please do the same

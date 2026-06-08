From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anytype: 0.54.11 -> 0.55.5
Date: Mon, 08 Jun 2026 23:04:36 +0000
Message-ID: <520906.rc3376841032@nixpkgs.nixlore.dev>
In-Reply-To: <520906.patch.2684678b1ebb@nixpkgs.nixlore.dev>
References: <520906@nixpkgs.nixlore.dev> <520906.patch.2684678b1ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520906#discussion_r3376841032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -1,57 +1,117 @@
> [...]
>      pkg-config
>      go
> +    protobuf
>      copyDesktopItems
> +    makeWrapper
> +    node-gyp
> +    stdenv.cc
> +    python311

```suggestion
    python3
```
might be that we need to add setuptools or so, but we absolutely do not want to add new usages for such an old python version.

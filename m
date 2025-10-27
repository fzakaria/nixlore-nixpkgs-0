From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knobkraft-orm: init at 2.7.1
Date: Mon, 27 Oct 2025 20:35:55 +0000
Message-ID: <454672.rc2467007245@nixpkgs.nixlore.dev>
In-Reply-To: <454672.patch.8a8374acb1f8@nixpkgs.nixlore.dev>
References: <454672@nixpkgs.nixlore.dev> <454672.patch.8a8374acb1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454672#discussion_r2467007245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knobkraft-orm/package.nix b/pkgs/by-name/kn/knobkraft-orm/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  ];
> +
> +  # Issue has been raised and should be resolved with next release.
> +  # CMakeLists.txt needs three more lines to properly build.
> +  patches = [ ./temporary.patch ];
> +
> +  cmakeFlags = [
> +    "-D PYTHON_VERSION_TO_EMBED=3.12"

```suggestion
    "-D PYTHON_VERSION_TO_EMBED=${python312.pythonVersion}"
```

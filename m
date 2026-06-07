From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.update-copyright: migrate to pyproject, enable __structuredAttrs, use finalAttrs
Date: Sun, 07 Jun 2026 22:08:47 +0000
Message-ID: <529259.rc3370164921@nixpkgs.nixlore.dev>
In-Reply-To: <529259.patch.49178e282a12@nixpkgs.nixlore.dev>
References: <529259@nixpkgs.nixlore.dev> <529259.patch.49178e282a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529259#discussion_r3370164921
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/update-copyright/default.nix b/pkgs/development/python-modules/update-copyright/default.nix
> @@ -3,27 +3,34 @@
> [...]
> +  # Has no tests
> +  doCheck = false;
> +
>    meta = {
>      description = "Automatic copyright update tool";
>      mainProgram = "update-copyright.py";
>      homepage = "http://blog.tremily.us/posts/update-copyright";
>      license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```

See file header.

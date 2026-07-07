From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devsy, devsy-desktop: init at 1.16.2
Date: Tue, 07 Jul 2026 12:42:08 +0000
Message-ID: <539095.rc3536487630@nixpkgs.nixlore.dev>
In-Reply-To: <539095.patch.f01a14b283ec@nixpkgs.nixlore.dev>
References: <539095@nixpkgs.nixlore.dev> <539095.patch.f01a14b283ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539095#discussion_r3536487630
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devsy-desktop/package.nix b/pkgs/by-name/de/devsy-desktop/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +in
> +buildNpmPackage (finalAttrs: {
> +  pname = "devsy-desktop";
> +  inherit version src;
> +
> +  __structuredAttrs = true;
> +
> +  sourceRoot = "${src.name}/desktop";

```suggestion
  sourceRoot = "${finalAttrs.src.name}/desktop";
```

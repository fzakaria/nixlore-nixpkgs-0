From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gophie: init at 2.3.3
Date: Sat, 28 Nov 2026 20:11:04 +0000
Message-ID: <472348.rc4728632612@nixpkgs.nixlore.dev>
In-Reply-To: <472348.patch.6260c76dd6c0@nixpkgs.nixlore.dev>
References: <472348@nixpkgs.nixlore.dev> <472348.patch.6260c76dd6c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472348#discussion_r4728632612
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophie/package.nix b/pkgs/by-name/go/gophie/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  xdg-utils,
> +  copyDesktopItems,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "gophie";
> +  version = "2.3.3";
> +
> +  __structuredAttrs = true;

```suggestion
  __structuredAttrs = true;
  strictDeps = true;
```

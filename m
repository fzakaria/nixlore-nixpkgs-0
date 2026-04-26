From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnote: init at 0.1.3
Date: Sun, 26 Apr 2026 09:41:50 +0000
Message-ID: <512095.rc3143289335@nixpkgs.nixlore.dev>
In-Reply-To: <512095.patch.726c36a210db@nixpkgs.nixlore.dev>
References: <512095@nixpkgs.nixlore.dev> <512095.patch.726c36a210db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512095#discussion_r3143289335
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nn/nnote/package.nix b/pkgs/by-name/nn/nnote/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  python3Packages,
> +  fetchPypi,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "nnote";
> +  version = "0.1.3";
> +

see https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166
```suggestion
   __structuredAttrs = true;
```

From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] licomp-toolkit: init at 0.5.20
Date: Mon, 08 Jun 2026 08:40:08 +0000
Message-ID: <529429.rc3371806726@nixpkgs.nixlore.dev>
In-Reply-To: <529429.patch.e65518d7b343@nixpkgs.nixlore.dev>
References: <529429@nixpkgs.nixlore.dev> <529429.patch.e65518d7b343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529429#discussion_r3371806726
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/foss-flame/default.nix b/pkgs/development/python-modules/foss-flame/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  spdx-license-list,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "foss-flame";
> +  version = "0.21.8";
> +  __structuredAttrs = true;
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```

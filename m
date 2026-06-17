From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] semble: init at 0.3.3
Date: Wed, 17 Jun 2026 20:06:25 +0000
Message-ID: <530834.rc3431118229@nixpkgs.nixlore.dev>
In-Reply-To: <530834.patch.7985a16c0b45@nixpkgs.nixlore.dev>
References: <530834@nixpkgs.nixlore.dev> <530834.patch.7985a16c0b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530834#discussion_r3431118229
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vicinity/default.nix b/pkgs/development/python-modules/vicinity/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  faiss,
> +  usearch,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "vicinity";
> +  version = "0.4.4";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```

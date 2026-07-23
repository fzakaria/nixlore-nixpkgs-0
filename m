From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyzhuyin: init at 0.0.3
Date: Thu, 23 Jul 2026 11:21:26 +0000
Message-ID: <520203.rc3637687479@nixpkgs.nixlore.dev>
In-Reply-To: <520203.r4763551955@nixpkgs.nixlore.dev>
References: <520203@nixpkgs.nixlore.dev> <520203.r4763551955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520203#discussion_r3637687479
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzhuyin/default.nix b/pkgs/development/python-modules/pyzhuyin/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchPypi {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-S8xht5BSZj/g2ny47N/kPEt0iEGLHf9MrDhEnfiIEdQ=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```
wheel is likely not needed

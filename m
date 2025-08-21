From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] keepercommander: init at 17.1.3
Date: Thu, 21 Aug 2025 18:49:49 +0000
Message-ID: <435507.rc2291876182@nixpkgs.nixlore.dev>
In-Reply-To: <435507.patch.848968fff1bc@nixpkgs.nixlore.dev>
References: <435507@nixpkgs.nixlore.dev> <435507.patch.848968fff1bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435507#discussion_r2291876182
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioice/default.nix b/pkgs/development/python-modules/aioice/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  version = "0.9.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-/CQBscS24ZNy6q6qKP0b2cv2sOQS5IYlKXxTtJXuvR4=";
> +  };
> +

```suggestion
nativeBuildInputs = [ unittestCheckHook ];
```

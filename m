From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] keepercommander: init at 17.1.3
Date: Thu, 21 Aug 2025 18:52:56 +0000
Message-ID: <435507.rc2291882456@nixpkgs.nixlore.dev>
In-Reply-To: <435507.patch.db20e7d26c2e@nixpkgs.nixlore.dev>
References: <435507@nixpkgs.nixlore.dev> <435507.patch.db20e7d26c2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435507#discussion_r2291882456
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keepercommander/default.nix b/pkgs/development/python-modules/keepercommander/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    owner = "Keeper-Security";
> +    repo = "Commander";
> +    rev = "21c5eabf05ca8031da97d3ab9b8bcdc8039c558c";
> +    hash = "sha256-LxVv3n8RsxDM8a4EogN70zxphgVgiAb+xgx4ZZmveIw=";
> +  };
> +
> +  build-system = [
> +    setuptools

```suggestion
  };
  
  nativeBuildInputs = [unittestCheckHook];

  build-system = [
    setuptools
```

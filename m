From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaookctl: init at 0-unstable-2025-08-25
Date: Thu, 11 Sep 2025 06:11:43 +0000
Message-ID: <441498.rc2338763427@nixpkgs.nixlore.dev>
In-Reply-To: <441498.patch.2445df419818@nixpkgs.nixlore.dev>
References: <441498@nixpkgs.nixlore.dev> <441498.patch.2445df419818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441498#discussion_r2338763427
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaookctl/package.nix b/pkgs/by-name/ya/yaookctl/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  pyproject = true;
> +  build-system = [ python3.pkgs.setuptools ];
> +
> +  dontCheckRuntimeDeps = true;
> +
> +  propagatedBuildInputs = with python3.pkgs; [

```suggestion
  dependencies = with python3.pkgs; [
```

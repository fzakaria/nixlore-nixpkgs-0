From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable-mouse: unstable-2024-02-23 -> 7.2.0
Date: Mon, 18 May 2026 23:05:53 +0000
Message-ID: <521083.rc3262695688@nixpkgs.nixlore.dev>
In-Reply-To: <521083@nixpkgs.nixlore.dev>
References: <521083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521083#discussion_r3262695688
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix b/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix
> @@ -8,21 +8,29 @@
> [...]
>    pyproject = true;
> -  build-system = [ setuptools ];
> +  build-system = [
> +    setuptools
> +    hatchling
> +  ];
>  
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```

From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] greaseweazle: init at 1.22
Date: Mon, 14 Jul 2025 16:39:11 +0000
Message-ID: <425132.rc2205354788@nixpkgs.nixlore.dev>
In-Reply-To: <425132.patch.dcf49f8e33e0@nixpkgs.nixlore.dev>
References: <425132@nixpkgs.nixlore.dev> <425132.patch.dcf49f8e33e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425132#discussion_r2205354788
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greaseweazle/package.nix b/pkgs/by-name/gr/greaseweazle/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  build-system = with python3.pkgs; [
> +    setuptools
> +    setuptools-scm
> +    wheel
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

```suggestion
  dependencies = with python3.pkgs; [
```

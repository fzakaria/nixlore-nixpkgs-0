From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq-fhs: init
Date: Thu, 02 Oct 2025 08:24:29 +0000
Message-ID: <446373.rc2397698435@nixpkgs.nixlore.dev>
In-Reply-To: <446373.patch.60d1037fa55a@nixpkgs.nixlore.dev>
References: <446373@nixpkgs.nixlore.dev> <446373.patch.60d1037fa55a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446373#discussion_r2397698435
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qq-fhs/package.nix b/pkgs/by-name/qq/qq-fhs/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +
> +    dontWrapGApps = true;
> +  };
> +
> +  targetPkgs = pkgs: [

```suggestion
  targetPkgs = _: [
```

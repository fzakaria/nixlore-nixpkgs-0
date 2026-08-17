From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratatouille: init at 0.90.0
Date: Mon, 17 Aug 2026 02:48:06 +0000
Message-ID: <548266.rc3793530079@nixpkgs.nixlore.dev>
In-Reply-To: <548266.patch.d9148c94336c@nixpkgs.nixlore.dev>
References: <548266@nixpkgs.nixlore.dev> <548266.patch.d9148c94336c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548266#discussion_r3793530079
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratatouille/package.nix b/pkgs/by-name/ra/ratatouille/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    hash = "sha256-yzSrI93yRESEPScxh1VyxsYzLBJIfJQLA4VP208vIO8=";
> +  };
> +
> +  vendorHash = null;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

```suggestion

```
nit: `-s` implies `-w`

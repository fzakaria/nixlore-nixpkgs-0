From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbcat: init at 1.0.0
Date: Wed, 27 Aug 2025 00:56:37 +0000
Message-ID: <437099.rc2302520068@nixpkgs.nixlore.dev>
In-Reply-To: <437099.patch.07bb2186dfe5@nixpkgs.nixlore.dev>
References: <437099@nixpkgs.nixlore.dev> <437099.patch.07bb2186dfe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437099#discussion_r2302520068
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbcat/package.nix b/pkgs/by-name/nb/nbcat/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  meta = with lib; {
> +    description = "Preview Jupyter notebooks directly in your terminal. Like cat but for `.ipynb` files!";
> +    homepage = "https://github.com/akopdev/nbcat/tree/v1.0.0";
> +    mainProgram = "nbcat";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [
> +      Tygo-van-den-Hurk
> +    ];

```suggestion
  meta = {
    description = "Preview Jupyter notebooks directly in your terminal. Like cat but for `.ipynb` files!";
    homepage = "https://github.com/akopdev/nbcat";
    mainProgram = "nbcat";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      Tygo-van-den-Hurk
    ];
```

From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fio-plot: 1.1.16
Date: Wed, 20 Aug 2025 00:57:39 +0000
Message-ID: <435004.rc2286721494@nixpkgs.nixlore.dev>
In-Reply-To: <435004.patch.a477a2ce9730@nixpkgs.nixlore.dev>
References: <435004@nixpkgs.nixlore.dev> <435004.patch.a477a2ce9730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435004#discussion_r2286721494
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fio-plot/package.nix b/pkgs/by-name/fi/fio-plot/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  meta = {
> +    description = "Create charts from FIO storage benchmark tool output";
> +    homepage = "https://github.com/louwrentius/fio-plot";
> +    license = lib.licenses.bsd3;
> +    mainProgram = "fio-plot";
> +    maintainers = with lib.maintainers; [ johnrichardrinehart ];
> +  };
> +}

Yeah you can just replace the whole thing with this.
```suggestion
{
  python3Packages,
}:

python3Packages.toPythonApplication python3Packages.fio_plot                                                     
```

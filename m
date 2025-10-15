From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Packaged sglauncher from SGDE
Date: Wed, 15 Oct 2025 15:10:21 +0000
Message-ID: <452256.rc2432958951@nixpkgs.nixlore.dev>
In-Reply-To: <452256.patch.4ab69e938117@nixpkgs.nixlore.dev>
References: <452256@nixpkgs.nixlore.dev> <452256.patch.4ab69e938117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452256#discussion_r2432958951
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sglauncher/package.nix b/pkgs/by-name/sg/sglauncher/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    mkdir -p $out/bin
> +    cp sglauncher $out/bin
> +  '';
> +
> +  meta = with pkgs.lib; {
> +    description = "Simple GTK Launcher";
> +    license = licenses.gpl3Only;
> +  };

```suggestion
meta = {
    description = "Simple GTK Program Launcher";
    homepage = "https://codeberg.org/ItsZariep/SGLauncher";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ reylak ];
    mainProgram = "sglauncher";
  };
```
you forgot to add yourself as maintainer

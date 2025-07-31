From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tk-safe: init at 25.8.1
Date: Thu, 31 Jul 2025 02:52:06 +0000
Message-ID: <428893.rc2244234103@nixpkgs.nixlore.dev>
In-Reply-To: <428893.patch.0e190f8bbde7@nixpkgs.nixlore.dev>
References: <428893@nixpkgs.nixlore.dev> <428893.patch.0e190f8bbde7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428893#discussion_r2244234103
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tk/tk-safe/package.nix b/pkgs/by-name/tk/tk-safe/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    homepage = "https://snapcraft.io/tk-safe";
> +    license = licenses.unfree;
> +    platforms = [ "x86_64-linux" ];
> +    # Vendored copy of Electron.
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    maintainers = with maintainers; [ felschr ];
> +    mainProgram = "tk-safe";
> +  };

```suggestion
  meta = {
    description = "Electronic medical record (ePA) by Techniker Krankenkasse (TK)";
    homepage = "https://snapcraft.io/tk-safe";
    license = lib.licenses.unfree;
    platforms = [ "x86_64-linux" ];
    # Vendored copy of Electron.
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    maintainers = with lib.maintainers; [ felschr ];
    mainProgram = "tk-safe";
  };
```

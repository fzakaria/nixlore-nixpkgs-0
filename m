From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keeper-password-manager-desktop: init at 17.5.0
Date: Fri, 29 May 2026 20:50:17 +0000
Message-ID: <492287.rc3326855418@nixpkgs.nixlore.dev>
In-Reply-To: <492287.patch.a91758975a83@nixpkgs.nixlore.dev>
References: <492287@nixpkgs.nixlore.dev> <492287.patch.a91758975a83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492287#discussion_r3326855418
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keeper-desktop/package.nix b/pkgs/by-name/ke/keeper-desktop/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    description = "Keeper Password Manager Desktop App";
> +    homepage = "https://keepersecurity.com";
> +    license = licenses.unfree;
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "keeperpasswordmanager";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    maintainers = with maintainers; [ mylesbolton ];
> +  };

```suggestion
  meta = {
    description = "Keeper Password Manager Desktop App";
    homepage = "https://keepersecurity.com";
    license = lib.licenses.unfree;
    platforms = [ "x86_64-linux" ];
    mainProgram = "keeperpasswordmanager";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    maintainers = with lib.maintainers; [ mylesbolton ];
  };
```

From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vita3k: init at 3821
Date: Fri, 03 Oct 2025 11:31:06 +0000
Message-ID: <448144.rc2401590876@nixpkgs.nixlore.dev>
In-Reply-To: <448144.patch.9109f5749810@nixpkgs.nixlore.dev>
References: <448144@nixpkgs.nixlore.dev> <448144.patch.9109f5749810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448144#discussion_r2401590876
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vita3k/package.nix b/pkgs/by-name/vi/vita3k/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta = with lib; {
> +    description = "Experimental PlayStation Vita emulator";
> +    homepage = "https://vita3k.org/";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ ekisu ];
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "vita3k";
> +  };

```suggestion
  meta = {
    description = "Experimental PlayStation Vita emulator";
    homepage = "https://vita3k.org/";
    license = lib.licenses.gpl2Only;
    maintainers = with lib.maintainers; [ ekisu ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "vita3k";
  };
```

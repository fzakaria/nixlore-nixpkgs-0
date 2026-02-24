From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvibrant: init at 1.1.0
Date: Tue, 24 Feb 2026 02:40:15 +0000
Message-ID: <492430.rc2844170435@nixpkgs.nixlore.dev>
In-Reply-To: <492430.patch.05fda05ad3a5@nixpkgs.nixlore.dev>
References: <492430@nixpkgs.nixlore.dev> <492430.patch.05fda05ad3a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492430#discussion_r2844170435
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvibrant/package.nix b/pkgs/by-name/nv/nvibrant/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    description = "Configure NVIDIA's Digital Vibrance on Wayland";
> +    homepage = "https://github.com/Tremeschin/nvibrant";
> +    license = licenses.gpl3;
> +    mainProgram = "nvibrant";
> +    maintainers = [ maintainers.mikaeladev ];
> +    platforms = intersectLists platforms.x86_64 platforms.linux;
> +  };
> +}

```suggestion
  meta = {
    description = "Configure NVIDIA's Digital Vibrance on Wayland";
    homepage = "https://github.com/Tremeschin/nvibrant";
    license = lib.licenses.gpl3Only;
    mainProgram = "nvibrant";
    maintainers = [ lib.maintainers.mikaeladev ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "nvibrant";
  };
})
```

From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hepdata-lib: init at 0.21.0
Date: Sun, 19 Jul 2026 22:50:37 +0000
Message-ID: <543620.rc3611502503@nixpkgs.nixlore.dev>
In-Reply-To: <543620.patch.b50475f27da0@nixpkgs.nixlore.dev>
References: <543620@nixpkgs.nixlore.dev> <543620.patch.b50475f27da0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543620#discussion_r3611502503
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hepdata-converter/default.nix b/pkgs/development/python-modules/hepdata-converter/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    description = "Library providing means of conversion between oldhepdata format and the new one, and the new one to csv / yoda / root etc";
> +    homepage = "https://github.com/HEPData/hepdata-converter";
> +    changelog = "https://github.com/HEPData/hepdata-converter/releases/tag/${version}";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ veprbl ];
> +    mainProgram = "hepdata-converter";
> +  };
> +}

```suggestion
})
```

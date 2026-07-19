From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hepdata-lib: init at 0.21.0
Date: Sun, 19 Jul 2026 22:52:08 +0000
Message-ID: <543620.rc3611504514@nixpkgs.nixlore.dev>
In-Reply-To: <543620.patch.b0edb6c558fd@nixpkgs.nixlore.dev>
References: <543620@nixpkgs.nixlore.dev> <543620.patch.b0edb6c558fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543620#discussion_r3611504514
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hepdata-validator/default.nix b/pkgs/development/python-modules/hepdata-validator/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  meta = {
> +    description = "JSON schema and validation code for HEPData submissions";
> +    homepage = "https://github.com/HEPData/hepdata-validator";
> +    changelog = "https://github.com/HEPData/hepdata-validator/releases/tag/${version}";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ veprbl ];
> +  };
> +}

```suggestion
})
```

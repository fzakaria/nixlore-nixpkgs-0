From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commonmeta: init at 0.35.2
Date: Tue, 04 Nov 2025 14:16:08 +0000
Message-ID: <458462.rc2490700568@nixpkgs.nixlore.dev>
In-Reply-To: <458462.patch.c53c32a5c6c1@nixpkgs.nixlore.dev>
References: <458462@nixpkgs.nixlore.dev> <458462.patch.c53c32a5c6c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458462#discussion_r2490700568
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commonmeta/package.nix b/pkgs/by-name/co/commonmeta/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +      commonmeta is a Go library to implement Commonmeta, the common Metadata Model for Scholarly Metadata. Use commonmeta to convert scholarly metadata in a variety of formats.
> +    '';
> +    homepage = "https://github.com/front-matter/commonmeta";
> +    changelog = "https://github.com/front-matter/commonmeta/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ryangibb ];
> +    mainProgram = "commonmeta";
> +  };

```suggestion
  meta = {
    description = "Go library and CLI for converting scholarly metadata";
    longDescription = ''
      commonmeta is a Go library to implement Commonmeta, the common Metadata Model for Scholarly Metadata. Use commonmeta to convert scholarly metadata in a variety of formats.
    '';
    homepage = "https://github.com/front-matter/commonmeta";
    changelog = "https://github.com/front-matter/commonmeta/releases/tag/v${version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ryangibb ];
    mainProgram = "commonmeta";
  };
```

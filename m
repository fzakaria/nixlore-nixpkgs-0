From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero-mcp: init at 0.15.1
Date: Fri, 30 Oct 2026 00:59:15 +0000
Message-ID: <563759.rc4419458940@nixpkgs.nixlore.dev>
In-Reply-To: <563759.patch.5f4d21235925@nixpkgs.nixlore.dev>
References: <563759@nixpkgs.nixlore.dev> <563759.patch.5f4d21235925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563759#discussion_r4419458940
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero-mcp/package.nix b/pkgs/by-name/zo/zotero-mcp/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    pdf = [
> +      ebooklib
> +      pymupdf
> +    ];
> +    scite = [
> +      requests
> +    ];
> +  };

```suggestion
  };
  
  postInstall = ''
    installSkill docs/skills/annotate-paper
  '';
```

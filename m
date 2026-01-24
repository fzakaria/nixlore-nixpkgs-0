From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcp-language-server: init at 0.1.1
Date: Sat, 24 Jan 2026 08:57:23 +0000
Message-ID: <482929.rc2723895401@nixpkgs.nixlore.dev>
In-Reply-To: <482929.patch.ea9609fef7bc@nixpkgs.nixlore.dev>
References: <482929@nixpkgs.nixlore.dev> <482929.patch.ea9609fef7bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482929#discussion_r2723895401
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-language-server/package.nix b/pkgs/by-name/mc/mcp-language-server/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    license = licenses.bsd3;
> +    homepage = "https://github.com/isaacphi/mcp-language-server";
> +    mainProgram = "mcp-language-server";
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [
> +      fayash
> +    ];
> +  };

```suggestion
  meta = {
    description = "Model Context Protocol server to interact with language servers";
    license = lib.licenses.bsd3;
    homepage = "https://github.com/isaacphi/mcp-language-server";
    mainProgram = "mcp-language-server";
    maintainers = with lib.maintainers; [
      fayash
    ];
  };
```

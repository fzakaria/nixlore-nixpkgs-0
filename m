From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icm: init at 0.10.49
Date: Thu, 14 May 2026 10:57:55 +0000
Message-ID: <519959.rc3240861118@nixpkgs.nixlore.dev>
In-Reply-To: <519959.patch.1d5f26488457@nixpkgs.nixlore.dev>
References: <519959@nixpkgs.nixlore.dev> <519959.patch.1d5f26488457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519959#discussion_r3240861118
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icm/package.nix b/pkgs/by-name/ic/icm/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  meta = with lib; {
> +    description = "Permanent memory system for AI agents with MCP integration";
> +    homepage = "https://github.com/rtk-ai/icm";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ jpds ];
> +    mainProgram = "icm";
> +    platforms = platforms.unix;
> +  };

```suggestion
  meta = {
    description = "Permanent memory system for AI agents with MCP integration";
    homepage = "https://github.com/rtk-ai/icm";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ jpds ];
    mainProgram = "icm";
    platforms = lib.platforms.unix;
  };
```
`with lib;` should be removed

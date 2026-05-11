From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-mcp-gateway: init at v0.36.0
Date: Mon, 11 May 2026 04:36:23 +0000
Message-ID: <482712.rc3216379850@nixpkgs.nixlore.dev>
In-Reply-To: <482712.r4260773317@nixpkgs.nixlore.dev>
References: <482712@nixpkgs.nixlore.dev> <482712.r4260773317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482712#discussion_r3216379850
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-mcp-gateway/package.nix b/pkgs/by-name/do/docker-mcp-gateway/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    mkdir -p $out/bin
> +    ln -s $out/libexec/docker/cli-plugins/docker-mcp $out/bin/docker-mcp
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Docker MCP Gateway - CLI plugin for managing Model Context Protocol servers";

```suggestion
    description = "Docker CLI plugin for managing Model Context Protocol servers";
```

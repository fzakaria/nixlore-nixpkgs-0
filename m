From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context7-mcp: init at 2.1.4
Date: Thu, 19 Mar 2026 13:47:13 +0000
Message-ID: <501304.rc2960171015@nixpkgs.nixlore.dev>
In-Reply-To: <501304.r3975248886@nixpkgs.nixlore.dev>
References: <501304@nixpkgs.nixlore.dev> <501304.r3975248886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501304#discussion_r2960171015
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/context7/package.nix b/pkgs/by-name/co/context7/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  meta = {
> +    description = "MCP Server for up-to-date code documentation for LLMs and AI code editors";
> +    homepage = "https://context7.com/";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ arunoruto ];
> +    mainProgram = "context7-mcp";
> +    platforms = [

NIT:

```suggestion
    platforms = with lib.platforms; linux ++ darwin;
```

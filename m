From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-mcp-server: init at 1.14.0
Date: Sat, 01 Aug 2026 12:02:51 +0000
Message-ID: <545338.rc3695566255@nixpkgs.nixlore.dev>
In-Reply-To: <545338.patch.7f09081b0036@nixpkgs.nixlore.dev>
References: <545338@nixpkgs.nixlore.dev> <545338.patch.7f09081b0036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545338#discussion_r3695566255
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mongodb-mcp-server/package.nix b/pkgs/by-name/mo/mongodb-mcp-server/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Model Context Protocol server to connect to MongoDB databases and MongoDB Atlas clusters";
> +    homepage = "https://github.com/mongodb-js/mongodb-mcp-server";

```suggestion
    homepage = "https://github.com/mongodb-js/mongodb-mcp-server";
    changelog = "https://github.com/mongodb-js/mongodb-mcp-server/releases/tag/v${finalAttrs.version}"
```

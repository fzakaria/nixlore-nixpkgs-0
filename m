From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hongdown: init at 0.3.2
Date: Thu, 15 Jan 2026 09:13:08 +0000
Message-ID: <478761.rc2693567349@nixpkgs.nixlore.dev>
In-Reply-To: <478761.patch.d6964203f5af@nixpkgs.nixlore.dev>
References: <478761@nixpkgs.nixlore.dev> <478761.patch.d6964203f5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478761#discussion_r2693567349
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hongdown/package.nix b/pkgs/by-name/ho/hongdown/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-POv+XGb7yq+KcaH22uDUiVa7IBErVK0E+DQlpdASoPw=";
> +  };
> +  cargoHash = "sha256-8g99laZgguGj7zYwXg4UFK1OxBM4dh3q/aArawZMaXs=";
> +  meta = {
> +    description = "Markdown formatter that enforces Hong Minhee's Markdown style conventions";
> +    mainProgram = "hongdown";
> +    homepage = "https://github.com/dahlia/hongdown";

```suggestion
    homepage = "https://github.com/dahlia/hongdown";
    changelog = "https://github.com/dahlia/hongdown/blob/main/CHANGES.md";
```

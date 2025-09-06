From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-code-router: init at 1.0.43
Date: Sat, 06 Sep 2025 13:19:57 +0000
Message-ID: <436853.rc2327378140@nixpkgs.nixlore.dev>
In-Reply-To: <436853.patch.03d1bf8a8fd7@nixpkgs.nixlore.dev>
References: <436853@nixpkgs.nixlore.dev> <436853.patch.03d1bf8a8fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436853#discussion_r2327378140
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-router/package.nix b/pkgs/by-name/cl/claude-code-router/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  # Build the UI separately
> +  claude-code-router-ui = buildNpmPackage {
> +    pname = "claude-code-router-ui";
> +    inherit version;
> +    inherit src;
> +
> +    sourceRoot = "source/ui"; # Point to the ui subdirectory

```suggestion
    sourceRoot = "${src.name}/ui"; # Point to the ui subdirectory
```

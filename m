From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.1.20
Date: Tue, 27 Jan 2026 07:17:03 +0000
Message-ID: <482651.rc2730594061@nixpkgs.nixlore.dev>
In-Reply-To: <482651.patch.710be23bf524@nixpkgs.nixlore.dev>
References: <482651@nixpkgs.nixlore.dev> <482651.patch.710be23bf524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482651#discussion_r2730594061
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-bin/package.nix b/pkgs/by-name/cl/claude-code-bin/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
> +    description = "Agentic coding tool that lives in your terminal, understands your codebase, and helps you code faster";
> +    homepage = "https://github.com/anthropics/claude-code";
> +    downloadPage = "https://claude.com/product/claude-code";

```suggestion
    downloadPage = "https://claude.com/product/claude-code";
    changelog = "https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md";
```

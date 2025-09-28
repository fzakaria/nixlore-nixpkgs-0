From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: init at 0.0.328
Date: Sun, 28 Sep 2025 08:37:16 +0000
Message-ID: <446186.rc2385048594@nixpkgs.nixlore.dev>
In-Reply-To: <446186.patch.a317a7aa43b2@nixpkgs.nixlore.dev>
References: <446186@nixpkgs.nixlore.dev> <446186.patch.a317a7aa43b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446186#discussion_r2385048594
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  dontNpmBuild = true;
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
> +
> +  meta = {
> +    description = "GitHub Copilot CLI brings the power of Copilot coding agent directly to your terminal";
> +    homepage = "https://github.com/github/copilot-cli";

```suggestion
    homepage = "https://github.com/github/copilot-cli";
    changelog = "https://github.com/github/copilot-cli/releases/tag/v${version}";
```

or

```suggestion
    homepage = "https://github.com/github/copilot-cli";
    changelog = "https://github.com/github/copilot-cli/blob/v${version}/changelog.md";
```

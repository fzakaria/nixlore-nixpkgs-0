From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glim: init at 0.2.1
Date: Tue, 02 Sep 2025 19:31:46 +0000
Message-ID: <439631.rc2316980632@nixpkgs.nixlore.dev>
In-Reply-To: <439631.patch.84c0af6b3ea7@nixpkgs.nixlore.dev>
References: <439631@nixpkgs.nixlore.dev> <439631.patch.84c0af6b3ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439631#discussion_r2316980632
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glim/package.nix b/pkgs/by-name/gl/glim/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "TUI for monitoring GitLab CI/CD pipelines and projects";
> +    homepage = "https://github.com/junkdog/glim.git";
> +    changelog = "https://github.com/junkdog/glim/blob/glim-v${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/junkdog/glim/releases/tag/glim-v${finalAttrs.version}";
```

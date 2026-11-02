From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ast-metrics: init at 0.43.1
Date: Mon, 02 Nov 2026 18:57:48 +0000
Message-ID: <562000.rc4446480088@nixpkgs.nixlore.dev>
In-Reply-To: <562000.patch.4731bf2fcc74@nixpkgs.nixlore.dev>
References: <562000@nixpkgs.nixlore.dev> <562000.patch.4731bf2fcc74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562000#discussion_r4446480088
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ast-metrics/package.nix b/pkgs/by-name/as/ast-metrics/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "v";
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  meta = {
> +    description = "AST Metrics measures complexity, coupling, architecture, bus factor and test quality for PHP, Go, Python, Rust, Java, C# and TypeScript";
> +    homepage = "https://ast-metrics.dev/";
> +    changelog = "https://github.com/ast-metrics/ast-metrics/releases/tag/v${finalAttrs.version}";

`changelog = "https://github.com/ast-metrics/ast-metrics/releases/tag/${finalAttrs.src.tag}";`

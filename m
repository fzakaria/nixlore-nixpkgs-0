From: "charlycoste" <charlycoste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ast-metrics: init at 0.43.1
Date: Wed, 04 Nov 2026 09:24:34 +0000
Message-ID: <562000.rc4465852476@nixpkgs.nixlore.dev>
In-Reply-To: <562000.rc4446488200@nixpkgs.nixlore.dev>
References: <562000@nixpkgs.nixlore.dev> <562000.rc4446488200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562000#discussion_r4465852476
X-GitHub-Login: charlycoste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ast-metrics/package.nix b/pkgs/by-name/as/ast-metrics/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  subPackages = [ "./cmd/ast-metrics" ];
> +
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "v";
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  meta = {
> +    description = "AST Metrics measures complexity, coupling, architecture, bus factor and test quality for PHP, Go, Python, Rust, Java, C# and TypeScript";

Done

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.oracle.oracle-java: init at 24.1.2
Date: Tue, 14 Oct 2025 23:20:05 +0000
Message-ID: <452061.rc2430730563@nixpkgs.nixlore.dev>
In-Reply-To: <452061.patch.9d2ea77076be@nixpkgs.nixlore.dev>
References: <452061@nixpkgs.nixlore.dev> <452061.patch.9d2ea77076be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452061#discussion_r2430730563
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix b/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  buildInputs = [
> +    jdk25
> +  ];
> +
> +  meta = {
> +    description = "Java Platform Extension for Visual Studio Code";

```suggestion
  meta = {
    changelog = "https://github.com/oracle/javavscode/releases/tag/v${mktplcRef.version}";
    description = "Java Platform Extension for Visual Studio Code";
```

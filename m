From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] specify-cli: init at 0.0.19
Date: Sat, 11 Oct 2025 22:54:36 +0000
Message-ID: <451163.rc2423198738@nixpkgs.nixlore.dev>
In-Reply-To: <451163.r3327670668@nixpkgs.nixlore.dev>
References: <451163@nixpkgs.nixlore.dev> <451163.r3327670668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451163#discussion_r2423198738
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/specify-cli/default.nix b/pkgs/by-name/specify-cli/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    readchar
> +    truststore
> +  ];
> +
> +  pythonImportsCheck = [ "specify_cli" ];
> +
> +  meta = with lib; {
> +    description = "A command-line tool that bootstraps projects for Spec-Driven Development (SDD) and works with AI coding agents like GitHub Copilot and Gemini.";

```suggestion
    description = "CLI tool to bootstraps projects for SDD and works with AI coding agents";
```

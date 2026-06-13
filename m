From: "misogihagi" <misogihagi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghasec: init at 0.15.0
Date: Sat, 13 Jun 2026 02:24:00 +0000
Message-ID: <515502.rc3407188531@nixpkgs.nixlore.dev>
In-Reply-To: <515502.rc3231706843@nixpkgs.nixlore.dev>
References: <515502@nixpkgs.nixlore.dev> <515502.rc3231706843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515502#discussion_r3407188531
X-GitHub-Login: misogihagi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghasec/package.nix b/pkgs/by-name/gh/ghasec/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "--version";
> +
> +  meta = {
> +    homepage = "https://github.com/koki-develop/ghasec/";
> +    description = "🫴 Catch security risks in your GitHub Actions workflows.";

Thank you for the advice! I was actually a bit worried that my description sounded too much like an advertisement.

Using the repository's original description as you suggested feels very "Nix-way" and fits perfectly. I've updated with "Security-focused linter for Github Actions workflows". Thanks again!

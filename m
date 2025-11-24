From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghalint: init at 1.5.3
Date: Mon, 24 Nov 2025 12:22:31 +0000
Message-ID: <464564.rc2556088984@nixpkgs.nixlore.dev>
In-Reply-To: <464564.patch.a4ba55ef2ae0@nixpkgs.nixlore.dev>
References: <464564@nixpkgs.nixlore.dev> <464564.patch.a4ba55ef2ae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464564#discussion_r2556088984
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghalint/package.nix b/pkgs/by-name/gh/ghalint/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "version";
> +
> +  meta = {
> +    homepage = "https://github.com/suzuki-shunsuke/ghalint";
> +    description = "GitHub Actions linter";

```suggestion
    description = "GitHub Actions linter for security best practices";
```

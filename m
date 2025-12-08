From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitex: init at 0.2.6
Date: Mon, 08 Dec 2025 16:07:27 +0000
Message-ID: <469016.rc2599214493@nixpkgs.nixlore.dev>
In-Reply-To: <469016.patch.e596fae0a6b1@nixpkgs.nixlore.dev>
References: <469016@nixpkgs.nixlore.dev> <469016.patch.e596fae0a6b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469016#discussion_r2599214493
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mitex/package.nix b/pkgs/by-name/mi/mitex/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "LaTeX support for Typst, CLI for Mitex";
> +    homepage = "https://mitex-rs.github.io/mitex/";

```suggestion
    homepage = "https://mitex-rs.github.io/mitex/";
    downloadPage = "https://github.com/mitex-rs/mitex";
```

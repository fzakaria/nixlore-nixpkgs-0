From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ona-cli: init at 20260522.11804.0
Date: Sun, 14 Jun 2026 21:38:36 +0000
Message-ID: <529948.rc3410299786@nixpkgs.nixlore.dev>
In-Reply-To: <529948.patch.576f1b4a257e@nixpkgs.nixlore.dev>
References: <529948@nixpkgs.nixlore.dev> <529948.patch.576f1b4a257e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529948#discussion_r3410299786
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/ona-cli/package.nix b/pkgs/by-name/on/ona-cli/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = [
> +    "version"
> +  ];
> +

sorry, since you only have one parameter a single string is preferred to a list.
```suggestion
  versionCheckProgramArg ="version";

```

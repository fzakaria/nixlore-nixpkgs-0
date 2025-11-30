From: "42LoCo42" <42LoCo42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pspy: init at 1.2.1
Date: Sun, 30 Nov 2025 08:45:53 +0000
Message-ID: <465624.rc2573517044@nixpkgs.nixlore.dev>
In-Reply-To: <465624.rc2573499286@nixpkgs.nixlore.dev>
References: <465624@nixpkgs.nixlore.dev> <465624.rc2573499286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465624#discussion_r2573517044
X-GitHub-Login: 42LoCo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/pspy/package.nix b/pkgs/by-name/ps/pspy/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--help";
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "Monitor linux processes without root permissions";
> +    homepage = "https://github.com/DominicBreuker/pspy";
> +    license = lib.licenses.gpl3;

Doesn't seem to be specified anywhere.

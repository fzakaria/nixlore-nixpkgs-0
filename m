From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acli: init at 1.3.7
Date: Sat, 01 Nov 2025 20:01:32 +0000
Message-ID: <446714.rc2483894021@nixpkgs.nixlore.dev>
In-Reply-To: <446714.patch.ebf0c14e73ac@nixpkgs.nixlore.dev>
References: <446714@nixpkgs.nixlore.dev> <446714.patch.ebf0c14e73ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446714#discussion_r2483894021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acli/package.nix b/pkgs/by-name/ac/acli/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  '';
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "-v";
> +  doInstallCheck = true;
> +
> +  passthru = {
> +    sources = {

Having the sources in passthru is kinda ugly. Please put it above.

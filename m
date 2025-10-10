From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscanner: init at 1.0.6
Date: Fri, 10 Oct 2025 00:00:41 +0000
Message-ID: <450188.rc2418211174@nixpkgs.nixlore.dev>
In-Reply-To: <450188.patch.8faa7bbf24fa@nixpkgs.nixlore.dev>
References: <450188@nixpkgs.nixlore.dev> <450188.patch.8faa7bbf24fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450188#discussion_r2418211174
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscanner/package.nix b/pkgs/by-name/os/oscanner/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  '';
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "-v";
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "An Oracle assessment framework developed in Java.";
> +    homepage = "http://www.cqure.net/wp/oscanner/";

This gives me a 404 error.

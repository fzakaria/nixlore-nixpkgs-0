From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmd-server: 1.13.0 -> 1.14.1
Date: Mon, 23 Mar 2026 17:45:23 +0000
Message-ID: <502650.rc2976593303@nixpkgs.nixlore.dev>
In-Reply-To: <502650.patch.6c0eb16a329a@nixpkgs.nixlore.dev>
References: <502650@nixpkgs.nixlore.dev> <502650.patch.6c0eb16a329a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502650#discussion_r2976593303
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmd-server/package.nix b/pkgs/by-name/fm/fmd-server/package.nix
> @@ -1,31 +1,33 @@
> [...]
> -  vendorHash = "sha256-d8QP6k7vEX0jBcpIMZymgOFYyKqGhND4Xa+mANg172s=";
> +  vendorHash = "sha256-cFIg9mOSQbrYHW4kg4aTeTaF+gy1jNpAlg8qepb81Jc=";
>  
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    versionCheckProgramArg = "version";
>  
>    doInstallCheck = true;
>    passthru.updateScript = nix-update-script { };

FYI, for such trivial packages, this does nothing. See:

- https://github.com/NixOS/nixpkgs/pull/502056

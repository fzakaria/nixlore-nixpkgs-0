From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmd-server: 1.13.0 -> 1.14.1
Date: Sun, 29 Mar 2026 12:19:06 +0000
Message-ID: <502650.rc3006140923@nixpkgs.nixlore.dev>
In-Reply-To: <502650.rc2976593303@nixpkgs.nixlore.dev>
References: <502650@nixpkgs.nixlore.dev> <502650.rc2976593303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502650#discussion_r3006140923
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

> This was already in place before my modification, should I delete this line?

It'd be nice to do that in a separate commit, but you don't have too.

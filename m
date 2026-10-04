From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: do not attempt to show def-value in `_module.check` error
Date: Sun, 04 Oct 2026 18:55:45 +0000
Message-ID: <569232.rc4178883698@nixpkgs.nixlore.dev>
In-Reply-To: <569232.patch.909171f72085@nixpkgs.nixlore.dev>
References: <569232@nixpkgs.nixlore.dev> <569232.patch.909171f72085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569232#discussion_r4178883698
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -482,12 +481,16 @@ checkConfigError '.*lib/tests/modules/deferred-module-error.nix, via option defe
>  # Check the file location information is propagated into submodules
>  checkConfigOutput the-file.nix config.submodule.internalFiles.0 ./submoduleFiles.nix
>  
> +# Verify that attempting to print definitions for an undeclared option doesn't evaluate  definition thunks with errors.

```suggestion
# Verify that attempting to print definitions for an undeclared option doesn't evaluate definition thunks with errors.
```

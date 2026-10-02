From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: do not attempt to show def-value in `_module.check` error
Date: Fri, 02 Oct 2026 18:41:15 +0000
Message-ID: <569232.rc4168726395@nixpkgs.nixlore.dev>
In-Reply-To: <569232.patch.909171f72085@nixpkgs.nixlore.dev>
References: <569232@nixpkgs.nixlore.dev> <569232.patch.909171f72085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569232#discussion_r4168726395
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/submodule-check-undeclared-throw.nix b/lib/tests/modules/submodule-check-undeclared-throw.nix
> @@ -0,0 +1,11 @@
> [...]
> +
> +{
> +  options.module = lib.mkOption {
> +    type = lib.types.submodule { };
> +  };
> +
> +  # error: evaluation aborted with the following error message: 'Value evaluated when it shouldn't be'
> +  # Tries to evaluate the definition value to format the undeclared option error.

Who tries that? We don't.

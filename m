From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asccli: init at 1.0.1
Date: Tue, 24 Mar 2026 21:51:59 +0000
Message-ID: <501799.rc2984479645@nixpkgs.nixlore.dev>
In-Reply-To: <501799.patch.cfe98c9d4cfc@nixpkgs.nixlore.dev>
References: <501799@nixpkgs.nixlore.dev> <501799.patch.cfe98c9d4cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501799#discussion_r2984479645
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asccli/package.nix b/pkgs/by-name/as/asccli/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  nativeCheckInputs = [ git ];
> +  checkFlags =
> +    let
> +      skippedTests = [

Did you try running tests with `ASC_BYPASS_KEYCHAIN=1`, as suggested in https://github.com/rudrankriyam/App-Store-Connect-CLI/blob/main/CONTRIBUTING.md?

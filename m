From: "joshgodsiff" <joshgodsiff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smithy-cli: init at version 1.68.0
Date: Wed, 04 Mar 2026 04:35:06 +0000
Message-ID: <496404.rc2881746148@nixpkgs.nixlore.dev>
In-Reply-To: <496404.rc2881684251@nixpkgs.nixlore.dev>
References: <496404@nixpkgs.nixlore.dev> <496404.rc2881684251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496404#discussion_r2881746148
X-GitHub-Login: joshgodsiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests = {
> +    version = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +    };

I've squashed the changes down to just be the init commit.

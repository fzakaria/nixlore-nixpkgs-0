From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: fix regression in `buildComposerProject2`
Date: Tue, 30 Dec 2025 22:15:41 +0000
Message-ID: <475201.rc2653996535@nixpkgs.nixlore.dev>
In-Reply-To: <475201.patch.ab729870ff8c@nixpkgs.nixlore.dev>
References: <475201@nixpkgs.nixlore.dev> <475201.patch.ab729870ff8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475201#discussion_r2653996535
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v2/build-composer-project.nix b/pkgs/build-support/php/builders/v2/build-composer-project.nix
> @@ -93,9 +96,6 @@ let
>              php
>              composer
>              composerLock
> -            composerNoDev
> -            composerNoPlugins
> -            composerNoScripts
>              composerStrictValidation

I believe those flags should stay in there.

From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/php: drop unused `moreutils` dependency
Date: Wed, 16 Jul 2025 13:49:21 +0000
Message-ID: <425760.rc2210501704@nixpkgs.nixlore.dev>
In-Reply-To: <425760.rc2210388786@nixpkgs.nixlore.dev>
References: <425760@nixpkgs.nixlore.dev> <425760.rc2210388786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425760#discussion_r2210501704
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v1/hooks/default.nix b/pkgs/build-support/php/builders/v1/hooks/default.nix
> @@ -20,7 +19,6 @@ in
>      name = "composer-repository-hook.sh";
>      propagatedBuildInputs = [

Oops:

>        error: function 'makeSetupHook' called with unexpected argument 'propagatedNativeBuildInputs'

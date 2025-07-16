From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/php: drop unused `moreutils` dependency
Date: Wed, 16 Jul 2025 13:11:20 +0000
Message-ID: <425760.rc2210388786@nixpkgs.nixlore.dev>
In-Reply-To: <425760.patch.3e2c2cd8f45e@nixpkgs.nixlore.dev>
References: <425760@nixpkgs.nixlore.dev> <425760.patch.3e2c2cd8f45e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425760#discussion_r2210388786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v1/hooks/default.nix b/pkgs/build-support/php/builders/v1/hooks/default.nix
> @@ -20,7 +19,6 @@ in
>      name = "composer-repository-hook.sh";
>      propagatedBuildInputs = [

Shouldn't this be propagatedNativeBuildInputs?

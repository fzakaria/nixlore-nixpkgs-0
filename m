From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequoia-chameleon-gnupg: add wrappers to mimic gpg
Date: Mon, 13 Apr 2026 08:23:43 +0000
Message-ID: <507547.rc3071713956@nixpkgs.nixlore.dev>
In-Reply-To: <507547.patch.ceb5ad8e3243@nixpkgs.nixlore.dev>
References: <507547@nixpkgs.nixlore.dev> <507547.patch.ceb5ad8e3243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507547#discussion_r3071713956
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
> @@ -66,5 +66,6 @@ rustPlatform.buildRustPackage rec {
>      license = lib.licenses.gpl3Plus;
>      maintainers = with lib.maintainers; [ nickcao ];
>      mainProgram = "gpg-sq";
> +    priority = 5;

It'd be better to explain the reason behind this in a comment here rather then in the commit message. Also, it's not intended for them to be able to exist in the same profile - that is still not recommended.

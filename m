From: "state-plumber" <state-plumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequoia-chameleon-gnupg: add wrappers to mimic gpg
Date: Tue, 14 Apr 2026 07:32:42 +0000
Message-ID: <507547.rc3077814379@nixpkgs.nixlore.dev>
In-Reply-To: <507547.rc3071713956@nixpkgs.nixlore.dev>
References: <507547@nixpkgs.nixlore.dev> <507547.rc3071713956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507547#discussion_r3077814379
X-GitHub-Login: state-plumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
> @@ -66,5 +66,6 @@ rustPlatform.buildRustPackage rec {
>      license = lib.licenses.gpl3Plus;
>      maintainers = with lib.maintainers; [ nickcao ];
>      mainProgram = "gpg-sq";
> +    priority = 5;

Comment added.

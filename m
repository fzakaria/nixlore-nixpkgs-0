From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alloy: set meta.mainProgram
Date: Sun, 15 Nov 2026 17:14:19 +0000
Message-ID: <588655.rc4579364716@nixpkgs.nixlore.dev>
In-Reply-To: <588655.patch.8d813785d83c@nixpkgs.nixlore.dev>
References: <588655@nixpkgs.nixlore.dev> <588655.patch.8d813785d83c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588655#discussion_r4579364716
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/alloy/default.nix b/pkgs/development/tools/alloy/default.nix
> @@ -64,6 +64,7 @@ let
>          license = lib.licenses.mit;
>          platforms = lib.platforms.unix;
>          maintainers = with lib.maintainers; [ notbandali ];
> +        mainProgram = pname;

Although normally interpolating `pname` here is wrong, this package does many wrong things in general so this is probably fine, pending a refactor.

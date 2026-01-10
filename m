From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/fish: set absolute path in babelfishTranslate
Date: Sat, 10 Jan 2026 08:53:46 +0000
Message-ID: <478669.rc2678470502@nixpkgs.nixlore.dev>
In-Reply-To: <478669.rc2678459078@nixpkgs.nixlore.dev>
References: <478669@nixpkgs.nixlore.dev> <478669.rc2678459078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478669#discussion_r2678470502
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -48,7 +48,7 @@ let
>      path: name:
>      pkgs.runCommandLocal "${name}.fish" {
>        nativeBuildInputs = [ pkgs.babelfish ];

I thought all that did was add a $PATH export to the script. Guess I was thinking of another text writer function.

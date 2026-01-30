From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beekeeper-studio: 5.5.3 -> 5.5.5
Date: Fri, 30 Jan 2026 16:23:31 +0000
Message-ID: <485015.rc2747033575@nixpkgs.nixlore.dev>
In-Reply-To: <485015.rc2746438197@nixpkgs.nixlore.dev>
References: <485015@nixpkgs.nixlore.dev> <485015.rc2746438197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485015#discussion_r2747033575
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
> @@ -160,6 +160,5 @@ stdenv.mkDerivation (finalAttrs: {
>        "aarch64-darwin"
>        "x86_64-darwin"
>      ];
> -    knownVulnerabilities = [ "Electron version 32 is EOL" ];

no problem, but please squash it into a single `beekeeper-studio: 5.5.3 -> 5.5.5` commit

From: "pkpbynum" <pkpbynum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nix: Support local-only store
Date: Tue, 30 Jun 2026 19:21:01 +0000
Message-ID: <536721.rc3501293179@nixpkgs.nixlore.dev>
In-Reply-To: <536721.rc3500749738@nixpkgs.nixlore.dev>
References: <536721@nixpkgs.nixlore.dev> <536721.rc3500749738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536721#discussion_r3501293179
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
> @@ -166,21 +146,12 @@ in
>  
>      nix = {
>  
> -      enable = lib.mkOption {
> +      enableDaemon = lib.mkOption {

revised [0daad59](https://github.com/NixOS/nixpkgs/pull/536721/commits/0daad59d4b3f2944c0dd419cc1eb56444280380f), perhaps in another PR the other `daemon*` options should be moved under this scope?

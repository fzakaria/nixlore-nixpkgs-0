From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.V8: unpin icu
Date: Tue, 14 Jul 2026 13:02:37 +0000
Message-ID: <541719.rc3579166917@nixpkgs.nixlore.dev>
In-Reply-To: <541719.rc3578571953@nixpkgs.nixlore.dev>
References: <541719@nixpkgs.nixlore.dev> <541719.rc3578571953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541719#discussion_r3579166917
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1122,7 +1122,9 @@ let
>      ];
>      V8 = with pkgs; [
>        nodejs-slim_22.libv8

@aduh95 
@talyz (original author of the `libv8` output and the `.pc` file in https://github.com/NixOS/nixpkgs/pull/147506)

Could I get your opinion on what should be done about having to follow the icu version of nodejs?

Related PR: https://github.com/NixOS/nixpkgs/pull/539849/

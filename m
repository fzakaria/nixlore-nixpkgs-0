From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.git: 2.37pre20261124_e7386085 -> 2.37pre20261202_edcb7373
Date: Wed, 02 Dec 2026 16:11:11 +0000
Message-ID: <596683.rc4772563507@nixpkgs.nixlore.dev>
In-Reply-To: <596683.rc4772550954@nixpkgs.nixlore.dev>
References: <596683@nixpkgs.nixlore.dev> <596683.rc4772550954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596683#discussion_r4772563507
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/default.nix b/pkgs/development/libraries/boost/default.nix
> @@ -33,4 +33,5 @@ in
>    boost190 = makeBoost ./1.90.nix;
>    boost191 = makeBoost ./1.91.nix;
>    boost192 = makeBoost ./1.92.nix;
> +  boost193 = makeBoost ./1.93.nix;

So +1 on adding boost193, not sure about the attribute name. Maybe it would be fine to keep boost193 and just update to the full release later

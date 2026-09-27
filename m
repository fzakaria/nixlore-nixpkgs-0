From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinact: 4.1.1 -> 5.0.0
Date: Sun, 27 Sep 2026 18:50:18 +0000
Message-ID: <567248.rc4116512696@nixpkgs.nixlore.dev>
In-Reply-To: <567248.rc4114192149@nixpkgs.nixlore.dev>
References: <567248@nixpkgs.nixlore.dev> <567248.rc4114192149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567248#discussion_r4116512696
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
> @@ -11,18 +11,19 @@
>  let
>    mainProgram = "pinact";
>  in
> -buildGoModule (finalAttrs: {
> +buildGo127Module (finalAttrs: {

Good catch! I squashed and added you as a co-author in 32152f7bdce8c3efd581b490d49bee1f2ed3b2b0.

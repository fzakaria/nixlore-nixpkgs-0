From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] git: fix t7703 on zfs
Date: Wed, 29 Apr 2026 10:25:55 +0000
Message-ID: <514701.rc3160234853@nixpkgs.nixlore.dev>
In-Reply-To: <514701.patch.7f4300ca73f9@nixpkgs.nixlore.dev>
References: <514701@nixpkgs.nixlore.dev> <514701.patch.7f4300ca73f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514701#discussion_r3160234853
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -537,6 +537,8 @@ stdenv.mkDerivation (finalAttrs: {
>      disable_test t4122-apply-symlink-inside
>      disable_test t7513-interpret-trailers
>      disable_test t2200-add-update
> +    # https://github.com/NixOS/nixpkgs/issues/498789
> +    disable_test t7703-repack-geometric

I am currently checking if this is still needed with less build cores.

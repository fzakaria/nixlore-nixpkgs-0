From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Thu, 15 Oct 2026 21:21:28 +0000
Message-ID: <569770.rc4288407527@nixpkgs.nixlore.dev>
In-Reply-To: <569770.patch.5253ee8797e6@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.patch.5253ee8797e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4288407527
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -64,11 +64,6 @@ let
>          mkdir -p $out
>          find . -type d -name node_modules -exec cp -R --parents {} $out \;
>  
> -        # opencode targets only Linux and Darwin (see meta.platforms), so the
> -        # Windows executables that "bun install --os=*" fetches are never
> -        # executed. Dropping them keeps the output reproducible on hosts whose
> -        # security endpoint agents scan the store, and removes the vulnerable
> -        # bundled 7za.exe that will be quarantined.

Same question

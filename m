From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lark-cli: add updateScript
Date: Thu, 02 Jul 2026 16:33:45 +0000
Message-ID: <537416.rc3514658856@nixpkgs.nixlore.dev>
In-Reply-To: <537416.rc3509908990@nixpkgs.nixlore.dev>
References: <537416@nixpkgs.nixlore.dev> <537416.rc3509908990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537416#discussion_r3514658856
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lark-cli/package.nix b/pkgs/by-name/la/lark-cli/package.nix
> @@ -57,6 +57,8 @@ buildGoModule (finalAttrs: {
>      "-X github.com/larksuite/cli/internal/build.Date=2026-06-01"
>    ];
>  
> +  passthru.updateScript = ./update.sh;

I did a similar thing on flet-client-flutter that lacked a pubspec lockfile. The update script saves the file in the repo and r-ryantm updates that.

Heck, impure derivations would help a lot in these cases.

From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meli: 0.8.13 -> 0.9
Date: Mon, 02 Nov 2026 13:48:55 +0000
Message-ID: <582224.rc4443151672@nixpkgs.nixlore.dev>
In-Reply-To: <582224.patch.8c3928687153@nixpkgs.nixlore.dev>
References: <582224@nixpkgs.nixlore.dev> <582224.patch.8c3928687153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582224#discussion_r4443151672
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meli/package.nix b/pkgs/by-name/me/meli/package.nix
> @@ -72,6 +76,11 @@ rustPlatform.buildRustPackage rec {
>          lib.makeLibraryPath ([ gpgme ] ++ lib.optional withNotmuch notmuch)
>        } \
>        --prefix PATH : ${lib.makeBinPath [ gnum4 ]}

gnum4 not needed anymore I need to remove it

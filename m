From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfsam-basic: build from source
Date: Sun, 14 Dec 2025 14:31:54 +0000
Message-ID: <469571.rc2617180163@nixpkgs.nixlore.dev>
In-Reply-To: <469571.patch.d46a735b970b@nixpkgs.nixlore.dev>
References: <469571@nixpkgs.nixlore.dev> <469571.patch.d46a735b970b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469571#discussion_r2617180163
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfsam-basic/package.nix b/pkgs/by-name/pd/pdfsam-basic/package.nix
> @@ -92,6 +111,9 @@ stdenv.mkDerivation (finalAttrs: {
>      ];
>      license = lib.licenses.agpl3Plus;
>      platforms = [ "x86_64-linux" ];

Can we lift this now?

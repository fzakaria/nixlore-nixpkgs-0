From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parted: 3.6 -> 3.7
Date: Fri, 17 Apr 2026 11:40:09 +0000
Message-ID: <509452.rc3099962103@nixpkgs.nixlore.dev>
In-Reply-To: <509452.rc3096293473@nixpkgs.nixlore.dev>
References: <509452@nixpkgs.nixlore.dev> <509452.rc3096293473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509452#discussion_r3099962103
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parted/package.nix b/pkgs/by-name/pa/parted/package.nix
> @@ -52,6 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional (gettext != null) gettext
>    ++ lib.optional (lvm2 != null) lvm2;

thanks for the info, gonna make a pr later fixing this here

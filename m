From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dokieli: update to 0-unstable-2026-08-10, fix license
Date: Wed, 12 Aug 2026 14:39:42 +0000
Message-ID: <551891.rc3767425406@nixpkgs.nixlore.dev>
In-Reply-To: <551891.patch.6e76e11deec2@nixpkgs.nixlore.dev>
References: <551891@nixpkgs.nixlore.dev> <551891.patch.6e76e11deec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551891#discussion_r3767425406
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
> @@ -80,8 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Clientside editor for decentralised article publishing, annotations and social interactions";
>      homepage = "https://github.com/dokieli/dokieli";
>      license = with lib.licenses; [

Use the new license operators licenses.OR and licenses.AND

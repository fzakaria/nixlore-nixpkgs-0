From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove unreachable homepages
Date: Sat, 26 Sep 2026 19:28:03 +0000
Message-ID: <566973.rc4112497107@nixpkgs.nixlore.dev>
In-Reply-To: <566973.rc4108999177@nixpkgs.nixlore.dev>
References: <566973@nixpkgs.nixlore.dev> <566973.rc4108999177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566973#discussion_r4112497107
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libdlcr/package.nix b/pkgs/by-name/li/libdlcr/package.nix
> @@ -36,7 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    meta = {
>      description = "Dragon Labs CR-8 Host Driver and Utilities";
> -    homepage = "https://dragnlabs.com/";

I've dropped the commit

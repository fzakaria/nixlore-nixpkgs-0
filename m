From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove unreachable homepages
Date: Fri, 25 Sep 2026 22:23:02 +0000
Message-ID: <566973.rc4109105255@nixpkgs.nixlore.dev>
In-Reply-To: <566973.rc4108992738@nixpkgs.nixlore.dev>
References: <566973@nixpkgs.nixlore.dev> <566973.rc4108992738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566973#discussion_r4109105255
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

Personally, I think it's no more useful than a 404 page, but I can undo the change if need be.

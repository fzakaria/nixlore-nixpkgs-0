From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove unreachable homepages
Date: Fri, 25 Sep 2026 22:29:02 +0000
Message-ID: <566973.rc4109134859@nixpkgs.nixlore.dev>
In-Reply-To: <566973.rc4108992738@nixpkgs.nixlore.dev>
References: <566973@nixpkgs.nixlore.dev> <566973.rc4108992738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566973#discussion_r4109134859
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libdlcr/package.nix b/pkgs/by-name/li/libdlcr/package.nix
> @@ -36,7 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    meta = {
>      description = "Dragon Labs CR-8 Host Driver and Utilities";
> -    homepage = "https://dragnlabs.com/";

I'd say just remove it if you don't think it's useful. I only question its usefulness because the website could change and add relevant information, but that's 100% hypothetical.

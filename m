From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: 3.6.7 -> 5.0.0
Date: Tue, 05 May 2026 11:30:07 +0000
Message-ID: <516017.rc3188051391@nixpkgs.nixlore.dev>
In-Reply-To: <516017.rc3186686129@nixpkgs.nixlore.dev>
References: <516017@nixpkgs.nixlore.dev> <516017.rc3186686129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516017#discussion_r3188051391
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nethack/package.nix b/pkgs/by-name/ne/nethack/package.nix
> @@ -179,7 +175,7 @@ stdenvUsed.mkDerivation (finalAttrs: {
> 
>      mkdir -p $out/bin
>      cat <<EOF >$out/bin/nethack

I'm not against simplifying things but I agree with @olduser101 that some things (the changes to the build "strategy" and the nethack wrapper script) are beyond the scope of a package update.
With your permission @liferooter I'm going to incorporate some of your changes into this PR.

Also, I think we should stick with leaving graphical window ports out of the default `nethack` package as this makes cross compiling to esoteric targets less of a headache and (from my somewhat uninformed guess) most people do not play with graphics.

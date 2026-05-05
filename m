From: "OldUser101" <OldUser101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: 3.6.7 -> 5.0.0
Date: Tue, 05 May 2026 11:00:20 +0000
Message-ID: <516017.rc3187889889@nixpkgs.nixlore.dev>
In-Reply-To: <516017.rc3186686129@nixpkgs.nixlore.dev>
References: <516017@nixpkgs.nixlore.dev> <516017.rc3186686129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516017#discussion_r3187889889
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nethack/package.nix b/pkgs/by-name/ne/nethack/package.nix
> @@ -179,7 +175,7 @@ stdenvUsed.mkDerivation (finalAttrs: {
> 
>      mkdir -p $out/bin
>      cat <<EOF >$out/bin/nethack

@liferooter 

I am happy with these changes, however I think it may be worth moving these to a separate pull request, linking back to this one, to keep it scoped for now? Another thing we should consider is whether to build with X11 and Qt support by default rather than having separate `nethack-x11` and `nethack-qt` packages.

@Feyorsh since you have a macOS system, would you be able to test these?

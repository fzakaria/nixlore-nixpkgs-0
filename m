From: "Simon-Laux" <Simon-Laux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vital: missing icon and desktop file
Date: Fri, 01 Aug 2025 21:18:59 +0000
Message-ID: <430221.c3145798042@nixpkgs.nixlore.dev>
In-Reply-To: <430221@nixpkgs.nixlore.dev>
References: <430221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430221#issuecomment-3145798042
X-GitHub-Login: Simon-Laux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to find out more information about the issue.

The problem is that the package source is not the same as on the vital website and the package is proprietary so I'm not sure what we are allowed to do an what not.

I downloaded the debian packages from both the source that the nix package uses (https://builds.vital.audio/VitalAudio/vital/1_5_5/VitalInstaller.deb) and from the official website (which requires a login):

https://github.com/user-attachments/assets/f10cde14-e702-427e-b62e-367cc4bbdf1e

left is the deb from the source we use, right is the official download, as you can see the official Debian package has both icons and desktop file.

---

So next the question is where we can get those files from (legally, from source without mirroring them somewhere else).

I found the desktop file on https://github.com/mtytel/vital/blob/main/standalone/vital.desktop (under GPL) , but that repo unfortunately doesn't contain the app icon. It only contains svgs for the components of the vital logo (https://github.com/mtytel/vital/blob/main/icons/vital_word_ring.svg).

The closest thing I found so far is the logo of their forum at https://vitalpublic.s3.dualstack.us-west-2.amazonaws.com/original/1X/8df2d4b7d6602a3a7f2014c765d4f780fa7c6eb6.png, which we could downscale (but it's not guaranteed that this link continues to exist).

The other option would be to contact the developer and ask them, I guess?

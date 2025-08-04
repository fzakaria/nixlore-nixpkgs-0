From: "Simon-Laux" <Simon-Laux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vital: missing icon and desktop file
Date: Mon, 04 Aug 2025 11:14:53 +0000
Message-ID: <430221.c3150177367@nixpkgs.nixlore.dev>
In-Reply-To: <430221@nixpkgs.nixlore.dev>
References: <430221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430221#issuecomment-3150177367
X-GitHub-Login: Simon-Laux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right now, we're getting VitalInstaller.zip, but all it takes to get the .deb file is to point it at VitalInstaller.deb.

not so easy unfortunately, already looked into https://builds.vital.audio/VitalAudio/vital/1_5_5/VitalInstaller.deb, it basically has the same problem that `VitalInstaller.zip` has, the screenshot in my post is comparing this debian package, with the official debian package that you get when you login to the vital website.

I planned to make a pr, but I gave up once I got stuck.
To continue I would need to know more about the history of this package, like where does `builds.vital.audio` come from?
would it be a good or a bad idea to contact the vital developer and ask them if they could provide the icons somewhere?

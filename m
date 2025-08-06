From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vital: missing icon and desktop file
Date: Wed, 06 Aug 2025 18:51:01 +0000
Message-ID: <430221.c3161231549@nixpkgs.nixlore.dev>
In-Reply-To: <430221@nixpkgs.nixlore.dev>
References: <430221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430221#issuecomment-3161231549
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To continue I would need to know more about the history of this package, like where does builds.vital.audio come from?

`builds.vital.audio` is a URL I found through the official website that the Vital downloads can be found at. TBH I'm not really sure how I found it any more 😅, but it was something along the lines of right-clicking on the download (in firefox's downloads UI) after it had completed and clicking "copy download link" and that gave it to me. That's what I thought at least, but I tried that just now and it gave me something else that has a token and a bunch of extra stuff that def. wouldn't work in a package. I think I might've searched down some other rabbit holes and maybe pressed F12 a few times to find it.

TL;DR I found it originally, but I'm not sure how I got it any more :P

---

As for the resources being missing in this release, it looks like the additional resources were included in earlier versions of Vital, but stopped being included sometime after v1.0.8. I found this by going through [the downloads page](https://account.vital.audio/?product=vital) through the vital account homepage and checking the older `.deb` installers for the missing resources. We might be able to download two .deb's as part of the package and use the resources from each of them. We can take the `/usr/share` folder from the [1.0.8](https://builds.vital.audio/VitalAudio/vital/1_0_8/VitalInstaller.deb) installer and we can get the actual binaries from the .deb in the newest release. What do you think about this?

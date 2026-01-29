From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Thu, 29 Jan 2026 12:08:31 +0000
Message-ID: <427528.c3817248203@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3817248203
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Sorry, could you please respond to my request of at least adding a feature-flag around this?

Doing so has been a thing for significant changes to core parts of NixOS for quite a while now and included unanimously welcomed changes (such as systemd-in-initrd & nixos-rebuild-ng for example) and has no discernible drawbacks IMO.

As it stands:
* This requires [manual intervention ](https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3798298956) for many, if not most, users of eduroam
* This breaks at least some uses of enterprise WiFi setup.
* There's no mention of this change or required adaptions in user setup (i.e. cert location & perms) in the release notes.

You seem to [_deliberately_ want to break user setups](https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3804045814) in order to force feedback: 

> I really did my best to test it as thoroughly as possible, but some setup are simply inaccessible to me. I know it's not fair, but sadly the only way to get some feedback for NixOS changes, as of lately, is to cause a breakage.

I do think this stance is unacceptable for a committer and kindly ask you to reconsider.
It's absolutely normal that you can't get a total view of all possible WiFi setups. And your goal to harden wpa_supplicant is laudable, but this kind of brute-force attempt is not okay IMO.

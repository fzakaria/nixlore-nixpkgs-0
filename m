From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Fri, 25 Jul 2025 18:11:42 +0000
Message-ID: <427615.c3119860475@nixpkgs.nixlore.dev>
In-Reply-To: <427615@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#issuecomment-3119860475
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for your contribution! I only realized now that the comments below have reached double digits, but I hope you don't mind that these are what brings your contributions more in line with what Nixpkgs expects.
> 
> I haven't tried it out yet, and I don't fullyunderstand how the build process works, so hopefully someone with more energy or familiarity can provide further insights.
> 
> In addition to code suggestions, the commit message for the second commit should be `dictdDBs.gcide: init at 0.53`. Also please remember to squash any fixups at the end, so the history remains clean.

Thanks for the rapid `&&` actionable feedback!  Oh and mind it I do not as main aim is to contribute, while also not making a mess ;-)

Build process is totally stolen from the [AUR `dict-gcide`](https://aur.archlinux.org/packages/dict-gcide), including the `sed-scripts`, because I use Arch BTW™ but am making a transition to NixOS.  Two things, so far, worthy of note;

- Git repo from AUR does not include Git tags or similar, so updates here are likely to lag
- It might have been smarter, and in the future/present smarter, to instead clone directly from AUR and run `PKGBUILD` script, then move stuff after

As for squashing and updating commit message, I'll be sure to do that once things are in an acceptable state, thanks for the correction(s)!

---

Update 2025-07-25 04:06 UTC: I've mostly got change requests sorted...  _mostly_...  And current commit changes are targeted to hopefully make reviewing through time a bit easier.  The `version` attribute and `libmaa` dependency are where I'm expecting are still wrong.

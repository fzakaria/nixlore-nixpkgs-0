From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.6.10.5815 -> 6.6.11.6052
Date: Tue, 02 Dec 2025 15:52:38 +0000
Message-ID: <467048.r3530881641@nixpkgs.nixlore.dev>
In-Reply-To: <467048@nixpkgs.nixlore.dev>
References: <467048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467048#pullrequestreview-3530881641
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/2d293cbfa5a793b4c50d17c05ef9e385b90edf6c/pkgs#package-updates

##### Reviewed points

Everything tested after cherry-picking onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/2d293cbfa5a793b4c50d17c05ef9e385b90edf6c):

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [x] all depending packages build  (*none*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More: Tested with Plasma6/X11/Pulseaudio (unchecked means "not tested"):

- [x] sidebar loads (albeit empty on my installation, cf. https://github.com/NixOS/nixpkgs/issues/344931 )
- [x] audio is "collected" by zoom: microphone test shows amplitude and repeats the audio
- [x] audio is produced: "Test speaker" generates audible ting-a-ling
- [x] other participant's audio in video conference is audible
- [x] other participants can hear me
- [x] other participant's camera picture is received/shown
- [x] other participants can see my camera picture
- [x] other participant's screen share is received/shown
- [x] other participants can see my screen sharing
- [x] "Participants" dialog box is shown (cf. https://github.com/NixOS/nixpkgs/issues/116355 )
- [ ] receiving an image via in-meeting chat is possible (cf. https://github.com/NixOS/nixpkgs/issues/452768 )
- [x] settings dialog is shown/useable  (cf. https://github.com/NixOS/nixpkgs/pull/410244 )
- [x] SSO works: Zoom starts Firefox, then Firefox calls back to Zoom after login, as usual
- [x] reading team chat messages works
- [x] writing team chat messages works
- [ ] sidebar shows content
- [ ] Pipewire
- [ ] Wayland
- [ ] xdg-desktop-portal (cf. https://github.com/NixOS/nixpkgs/issues/359533 )
- [ ] Darwin

##### Comments

In contrast to @r-ryantm's report, `zoom-us.tests` build/pass on my machine.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>

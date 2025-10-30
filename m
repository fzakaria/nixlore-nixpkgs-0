From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.6.5.5215 -> 6.6.6.5306
Date: Thu, 30 Oct 2025 15:27:08 +0000
Message-ID: <456891.r3400243841@nixpkgs.nixlore.dev>
In-Reply-To: <456891@nixpkgs.nixlore.dev>
References: <456891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456891#pullrequestreview-3400243841
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@philiptaron Can you check whether [the GNOME-Wayland problem](https://github.com/NixOS/nixpkgs/pull/456163#issuecomment-3451392441) got fixed in this version?

#### Review per https://github.com/NixOS/nixpkgs/tree/08dacfca559e1d7da38f3cf05f1f45ee9bfd213c/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *x86_64-linux*
- [x] executables tested on *x86_64-linux*
- [x] any change of upstream are verified (*none*)
- [x] the motives for any special packaging choices are documented (*none*)
- [ ] all depending packages build (*already done by @r-ryantm*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed (*none*)
- [x] patches that are remotely available are fetched rather than vendored (*none*)

More: Tested with Plasma6/X11/Pulseaudio on a NixOS 25.05 machine (unchecked means "not tested"), after rebasing onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/08dacfca559e1d7da38f3cf05f1f45ee9bfd213c):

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
- [x] receiving an image via in-meeting chat is possible (cf. https://github.com/NixOS/nixpkgs/issues/452768 )
- [x] settings dialog is shown/useable  (cf. https://github.com/NixOS/nixpkgs/pull/410244 )
- [x] SSO works: Zoom starts Firefox, then Firefox calls back to Zoom after login, as usual
- [x] reading team chat messages works as expected
- [x] writing team chat messages works
- [ ] sidebar shows content
- [ ] Pipewire
- [ ] Wayland
- [ ] xdg-desktop-portal (cf. https://github.com/NixOS/nixpkgs/issues/359533 )
- [ ] Darwin

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>

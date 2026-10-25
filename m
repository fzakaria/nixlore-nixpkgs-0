From: "ShellWen" <ShellWen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: noto-fonts-color-emoji: add the new 3D emoji fonts?
Date: Sun, 25 Oct 2026 03:08:00 +0000
Message-ID: <578611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578611
X-GitHub-Login: ShellWen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Google shipped the 3D emoji in upstream v2026-09-24-unicode18_0, but we only track the 2D font — #568697 just bumps that one to v2.057.

It is not really an update to the existing package: the 3D fonts are sbix instead of CBDT, and upstream ships them separately from the repo. Same family name though, so both installed at once would be another fontconfig priority mess (#172412 and friends), and it probably wants its own attribute.

I had a quick look and it renders fine in Chromium and Qt on NixOS, so using it is not the problem — sourcing is. The asset is ~800 MB for a font, and pulling LFS blobs from media.githubusercontent.com does not feel like a good canonical URL.

Would a noto-fonts-color-emoji-3d be welcome if I write it? I am happy to do the packaging and stick around for it, I just do not want to pick a bad source strategy by myself.

cc @Mathnerd314 @sternenseemann

AI disclosure: drafted with Hermes Agent (deepseek-flash), partly for English wording since it is not my first language; reviewed and tested by me.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578611

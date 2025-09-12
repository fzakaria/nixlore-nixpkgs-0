From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davfs2: 1.7.1 -> 1.7.2
Date: Fri, 12 Sep 2025 08:19:44 +0000
Message-ID: <442301.c3284256953@nixpkgs.nixlore.dev>
In-Reply-To: <442301@nixpkgs.nixlore.dev>
References: <442301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442301#issuecomment-3284256953
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442301`
Commit: `9dd0e1be2c1fe22cc31bde7045d8342b178628b9`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- davfs2
- tail-tray

---

Error logs: `x86_64-linux`

davfs2
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/6yrs8fvy755x06xbz31534pwdj2zy7g9-davfs2-1.7.2.tar.gz
source root is davfs2-1.7.2
setting SOURCE_DATE_EPOCH to timestamp 1756223158 of file &quot;davfs2-1.7.2/po/stamp-po&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/984w7vg6w1v3b2lnyhjw2wd8hs82b3vf-fix-sysconfdir.patch
patching file etc/Makefile.am
applying patch /nix/store/vfqa0mckmj3g5z7cbbzvprgs9ymvm9vg-disable-suid.patch
patching file src/Makefile.am
applying patch /nix/store/7igi2s24izpwwq3b9kisjscng6vqsvpv-0001-umount_davfs-substitute-ps-command.patch
patching file src/umount_davfs.c
Hunk #1 succeeded at 161 with fuzz 1 (offset 4 lines).
applying patch /nix/store/qnmmqwbpl46i1cmq8g1a2lgcalrnpnsi-0002-Make-sure-that-the-setuid-wrapped-umount-is-invoked.patch
patching file src/dav_fuse.c
patching file src/umount_davfs.c
applying patch /nix/store/zv3npcqaisj94799yibyf5x8ax16534z-neon-34.patch
patching file configure.ac
Hunk #1 FAILED at 37.
1 out of 1 hunk FAILED -- saving rejects to file configure.ac.rej</pre>

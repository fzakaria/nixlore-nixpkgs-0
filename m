From: "Xaver106" <Xaver106@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer: backspace and enter key presses ignored in emboss text add part popup.
Date: Mon, 27 Apr 2026 10:40:46 +0000
Message-ID: <428462.c4326273647@nixpkgs.nixlore.dev>
In-Reply-To: <428462@nixpkgs.nixlore.dev>
References: <428462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428462#issuecomment-4326273647
X-GitHub-Login: Xaver106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the issue with PrusaSlicer 2.9.4 on Wayland.
The Flatpak version is unaffected and uses the X11 backend (confirmed with xprop).

There are issues upstream describing the same/similar issues:
https://github.com/prusa3d/PrusaSlicer/issues/14250
https://github.com/prusa3d/PrusaSlicer/issues/12658

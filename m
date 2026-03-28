From: "Laurids33" <Laurids33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] opera: init at 129.0.5823.28
Date: Sat, 28 Mar 2026 20:46:15 +0000
Message-ID: <504489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504489
X-GitHub-Login: Laurids33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Opera: init at 129.0.5823.28

This PR adds the Opera web browser to Nixpkgs using the `by-name` structure. 
It also removes the legacy `throw` alias from `aliases.nix` to allow the name to be reused.

- [x] Tested using sandboxing
- [x] Built on platform(s): x86_64-linux
- [x] Tested execution of all binary files (`./result/bin/opera`)
- [x] Verified H.264 video playback (using `vivaldi-ffmpeg-codecs`)
- [x] Meets Nixpkgs contribution standards

I've added myself as a maintainer in a separate commit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504489
base-commit: f376f04461e4a4159c12b35882b330654a38a711

From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_=EF=BB=BFmusic-assistant:_2.9.4_->_2.9.6;_go-li?= =?utf-8?q?brespot:_init_at_0.7.4?=
Date: Fri, 10 Jul 2026 14:09:13 +0000
Message-ID: <537811.c4936185638@nixpkgs.nixlore.dev>
In-Reply-To: <537811@nixpkgs.nixlore.dev>
References: <537811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537811#issuecomment-4936185638
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like your `aarch64-linux` build failured because of an OOM when building the at that point not-yet-cached `python3Packages.torchaudio`. I did manage to successfully build it and the test on `aarch64-build-box.nix-community.org` just now.

https://github.com/music-assistant/server/releases/tag/2.9.6 :face_with_peeking_eye:

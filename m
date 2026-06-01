From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recordbox: 0.10.4 -> 0.11.0
Date: Mon, 01 Jun 2026 20:53:03 +0000
Message-ID: <522772.rc3337107779@nixpkgs.nixlore.dev>
In-Reply-To: <522772.patch.a72d17d3ce32@nixpkgs.nixlore.dev>
References: <522772@nixpkgs.nixlore.dev> <522772.patch.a72d17d3ce32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522772#discussion_r3337107779
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recordbox/package.nix b/pkgs/by-name/re/recordbox/package.nix

It'd be nice to have parity with amberol, which includes gst-libav:
https://github.com/NixOS/nixpkgs/blob/b51242d7d43689db2f3be91bd05d5b24fbb469c4/pkgs/by-name/am/amberol/package.nix#L74

ALAC playback currently fails with
```
2026-06-01T20:52:25.284101Z ERROR recordbox::player::backend: Error from element /GstPlayBin3:playbin3/GstURIDecodeBin3:uridecodebin3/GstDecodebin3:decodebin3-0: Your GStreamer installation is missing a plug-in.
```

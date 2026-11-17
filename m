From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-headless: enable rubberband filter
Date: Tue, 17 Nov 2026 10:42:16 +0000
Message-ID: <582261.c6945743889@nixpkgs.nixlore.dev>
In-Reply-To: <582261@nixpkgs.nixlore.dev>
References: <582261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582261#issuecomment-6945743889
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also breaks `rubberband` on `loongarch64-linux`, as well as on every exotic platform without OpenJDK binaries. I suppose `lib.meta.availableOn stdenv.buildPlatform jdk_headless` should also be added in addition to the existing `!stdenv.hostPlatform.isx86_32` condition.

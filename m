From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: Make sdl2 a dependency of ffplay
Date: Thu, 13 Nov 2025 17:48:31 +0000
Message-ID: <460295.r3460972255@nixpkgs.nixlore.dev>
In-Reply-To: <460295@nixpkgs.nixlore.dev>
References: <460295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460295#pullrequestreview-3460972255
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Crosse checked with source and indeed ffplay requires sdl2.

src: https://code.ffmpeg.org/FFmpeg/FFmpeg/src/commit/62184be5486ec06d6976c20931b30738c8e83fd8/configure#L4200

Reviewed-by: jopejoe1 <jopejoe1@users.noreply.github.com>

From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appstream: 1.1.3 -> 1.2.3
Date: Wed, 18 Nov 2026 23:11:14 +0000
Message-ID: <560255.c6994363297@nixpkgs.nixlore.dev>
In-Reply-To: <560255@nixpkgs.nixlore.dev>
References: <560255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560255#issuecomment-6994363297
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's refusing to give me the comment output for some reason, but i `nixpkgs-review`ed everything (on x86_64-linux) that didn't require me to build onnxruntime, `libretro.mame`, and `libretro.mame2016` since those were taking several hours to build. `hqplayer-desktop` was the only failure, and that was failing to download the `.deb` sources because the upstream url disappeared. other than that, no failures. i think all the regressions are solved now.

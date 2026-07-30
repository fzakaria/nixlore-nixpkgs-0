From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi-ffmpeg-codecs: fixes
Date: Thu, 30 Jul 2026 21:57:00 +0000
Message-ID: <544617.c5136680427@nixpkgs.nixlore.dev>
In-Reply-To: <544617@nixpkgs.nixlore.dev>
References: <544617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544617#issuecomment-5136680427
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't really fix the same issue #540805 was fixing. I'm still getting the `av_dynamic_hdr_smpte2094_app5_to_t35` error with this (`nixos-unstable` branch) but if I pin to the version in #540805 and switch to `chromium-ffmpeg-git`, it starts working again.

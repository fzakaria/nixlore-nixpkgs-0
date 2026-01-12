From: "jrobsonchase" <jrobsonchase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit-libwebrtc: 125-unstable-2025-07-25 -> 137-unstable-2026-03-12, enable x11 and pipewire, zed-editor: 0.226.5 -> 0.228.0
Date: Mon, 12 Jan 2026 20:14:03 +0000
Message-ID: <478907.c3740318548@nixpkgs.nixlore.dev>
In-Reply-To: <478907@nixpkgs.nixlore.dev>
References: <478907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478907#issuecomment-3740318548
X-GitHub-Login: jrobsonchase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, hm. I think this will break the zed build until the PR that requires it gets merged... bit of a chicken-and-egg problem.

I think we'll have to get the PR merged on the zed side with an override, and then do the zed and libwebrtc version bumps simultaneously.

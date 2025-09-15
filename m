From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bitsandbytes: 0.47.0 -> 0.48.1, support rocm
Date: Mon, 15 Sep 2025 19:34:16 +0000
Message-ID: <443210.c3293647546@nixpkgs.nixlore.dev>
In-Reply-To: <443210@nixpkgs.nixlore.dev>
References: <443210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443210#issuecomment-3293647546
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the suggestion + broken packages part. Also included the other passthru parts and the platform section.

One other thing I haven't mentioned is I trimmed out the CUDA part of the GPU targets bit. Potentially we'd need that for cuda too but the CMake does some bits and pieces around capabilities and I'm not sure what I'm doing with that so just dropped it.

---

I've also added myself to the maintainer list since if I'm adding all this extra nix I should at least help maintain it.
If we can get a thumbs up from @bcdarwin before any merge that'd be ideal. :slightly_smiling_face:

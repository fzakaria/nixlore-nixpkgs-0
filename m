From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webrtc-audio-processing_1: Fix compilation against gcc15
Date: Wed, 03 Dec 2025 06:49:57 +0000
Message-ID: <444039.c3605350317@nixpkgs.nixlore.dev>
In-Reply-To: <444039@nixpkgs.nixlore.dev>
References: <444039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444039#issuecomment-3605350317
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you recheck if cross still fails and undraft PR, if possible as
https://github.com/NixOS/nixpkgs/pull/440456 comes closer to merging.

From store path, I assume it was something similar to:
`pkgsCross.aarch64-multiplatform.webrtc-audio-processing_1`
and it builds fine for me with this PR on gcc15.
(I do not do much cross compiling, so maybe that is not it).

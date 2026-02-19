From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stb: 0-unstable-2023-01-29 -> 0-unstable-2025-10-26
Date: Thu, 19 Feb 2026 09:08:12 +0000
Message-ID: <491159.c3925777344@nixpkgs.nixlore.dev>
In-Reply-To: <491159@nixpkgs.nixlore.dev>
References: <491159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491159#issuecomment-3925777344
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For someone who is interested to make projects using old image_resize compatible with image_resize2, I found that in an older version of `timg`, I had written some adapter functions for the resize version. Maybe the leftover projects can be patched with similar adapter function(s) ?
https://github.com/hzeller/timg/blob/52d47bb2346beb6d371173823f9b6474e6ea30f1/src/stb-image-source.cc#L38-L61
(though I think that should be done in separate PRs)

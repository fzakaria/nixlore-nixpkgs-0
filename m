From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland: 1.1.19 -> 1.1.20
Date: Wed, 13 Aug 2025 11:51:31 +0000
Message-ID: <431501.r3115531499@nixpkgs.nixlore.dev>
In-Reply-To: <431501@nixpkgs.nixlore.dev>
References: <431501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431501#pullrequestreview-3115531499
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tiny diff, should be good to merge: https://github.com/NVIDIA/egl-wayland/compare/1.1.19...1.1.20

Unrelated to this update, I'm surprised it has such a big impact on other packages. I suspect many of those dependencies are actually looking for `libGL`/`libglvnd`.

Reviewed-by: Kiskae <Kiskae@users.noreply.github.com>

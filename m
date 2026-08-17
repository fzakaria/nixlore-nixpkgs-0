From: "Renna42" <Renna42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proton-ge-bin: GE-Proton11-3 -> GE-Proton11-5, add support for aarch64-linux
Date: Mon, 17 Aug 2026 20:32:17 +0000
Message-ID: <551916.r4954334429@nixpkgs.nixlore.dev>
In-Reply-To: <551916@nixpkgs.nixlore.dev>
References: <551916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551916#pullrequestreview-4954334429
X-GitHub-Login: Renna42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM 
and there are some describes: `dwproton` is fork of `proton-cachyos` and it included patches for some "anime games"
their build script are very similar so I just used a `overrideAttrs` for `dwproton-bin`

Reviewed-by: Renna42 <Renna42@users.noreply.github.com>

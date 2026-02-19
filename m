From: "JulHee" <JulHee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stb: 0-unstable-2023-01-29 -> 0-unstable-2025-10-26
Date: Thu, 19 Feb 2026 01:04:20 +0000
Message-ID: <491159.c3924097048@nixpkgs.nixlore.dev>
In-Reply-To: <491159@nixpkgs.nixlore.dev>
References: <491159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491159#issuecomment-3924097048
X-GitHub-Login: JulHee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any reason to leave the old version around? Do things not build with newer ones?

[Gamescope](https://github.com/ValveSoftware/gamescope/pull/981)  pins the old version before  `stb_image_resize.h` was deprecated in favor of `stb_image_resize2.h`.

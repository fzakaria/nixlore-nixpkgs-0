From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: 2.9.3 -> 2.10.2
Date: Wed, 15 Jul 2026 11:09:22 +0000
Message-ID: <541146.r4703489439@nixpkgs.nixlore.dev>
In-Reply-To: <541146@nixpkgs.nixlore.dev>
References: <541146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541146#pullrequestreview-4703489439
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good.

I've written [an overlay that implements the same change](https://github.com/me-and/nixcfg/blob/b5aaa6ca54c3ffcd729f67cb3f29334df626a2eb/overlays/pdal.nix), and I'm building pdal with that overlay now on aarch64-linux. It's slow going and looks like it won't be done for a while, but it has successfully got as far as compiling `pdal/private/gdal/Raster.cpp`, which was the previous failure.

Reviewed-by: me-and <me-and@users.noreply.github.com>

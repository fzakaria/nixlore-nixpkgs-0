From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scotch: 7.0.12 -> 7.0.18
Date: Thu, 17 Sep 2026 10:20:30 +0000
Message-ID: <550863.c5712753831@nixpkgs.nixlore.dev>
In-Reply-To: <550863@nixpkgs.nixlore.dev>
References: <550863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550863#issuecomment-5712753831
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.inria.fr/scotch/scotch/-/merge_requests/36 and https://gitlab.inria.fr/scotch/scotch/-/merge_requests/37 are open.

It looks like the 2 issues are solved after a `nix-update` to get 7.0.15 and:
```nix
  patches = [
    (fetchpatch2 {
      url = "https://gitlab.inria.fr/scotch/scotch/-/merge_requests/36.patch";
      hash = "sha256-v+0WkaKJSvPAoLzWbyfkFN2PVTkam2b9H2kFxP5znn0=";
    })
    (fetchpatch2 {
      url = "https://gitlab.inria.fr/scotch/scotch/-/merge_requests/37.patch";
      hash = "sha256-HEyb7drsWu9BZdmfLXKny9CgxcN/7aI6FVrwNnoex+8=";
    })
  ];
```

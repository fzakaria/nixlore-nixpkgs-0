From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: fix hash
Date: Wed, 06 May 2026 22:10:22 +0000
Message-ID: <517119.c4392565750@nixpkgs.nixlore.dev>
In-Reply-To: <517119@nixpkgs.nixlore.dev>
References: <517119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517119#issuecomment-4392565750
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct, I'm getting something else entirely:
```
error: hash mismatch in fixed-output derivation '/nix/store/zd12w15w4xdgkaqacps68wywa82iq5gg-xla-0-unstable-2026-02-21-deps.tar.drv':
         specified: sha256-QTUqcP5t91Z4s+esxxFz2tGJAJplWXWZuYPqcC7ld+E=
            got:    sha256-LhNFlt64y1qHSWssrA0fOcL939Xf+FJEdtWeHeo8R88=
error: build of '/nix/store/sfm4rrjdvjdh1s2mj7d7082ldikchwv0-xla-0-unstable-2026-02-21-deps.tar.drv' failed
```

iirc @GaetanLepage had a file sharing service that worked previously?

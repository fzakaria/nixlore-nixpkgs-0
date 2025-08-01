From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Fri, 01 Aug 2025 13:26:55 +0000
Message-ID: <428742.r3079248777@nixpkgs.nixlore.dev>
In-Reply-To: <428742@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#pullrequestreview-3079248777
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
Total 6466 (delta 986), reused 5377 (delta 0), pack-reused 0 (from 0)
Enumerating objects: 6466, done.
Nothing new to pack.
error: hash mismatch in fixed-output derivation '/nix/store/8160nbyqgcv5klafd8jxfr7j8nngkl1z-source.drv':
         specified: sha256-FWFNWw5uHQ7slVkGS0cHaH5ffMZzrBdKroIWrGqtYKI=
            got:    sha256-K0zaNkolnHn23D6+MYebxsPn0HlNSRBscjIIT6Zt9YI=
error: 1 dependencies of derivation '/nix/store/19k7gs3v2y8pp8h6yqrw4a1sbbd10p3i-offline.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9r9ygy5dxhfqy529c80h4g08vj1bazdj-offline.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lcp5chnsn59jvr96nyrhjzkxbl1qljf0-offline.drv' failed to build
error: 4 dependencies of derivation '/nix/store/5q8asbhgi6wabf45j4am2hh9jc433fqr-github-desktop-3.5.1.drv' failed to build
```

The CI fails to build due to this error btw

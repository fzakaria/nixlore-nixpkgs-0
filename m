From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asio: 1.36.0 -> 1.38.0
Date: Tue, 26 May 2026 21:49:04 +0000
Message-ID: <523871.c4549263703@nixpkgs.nixlore.dev>
In-Reply-To: <523871@nixpkgs.nixlore.dev>
References: <523871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523871#issuecomment-4549263703
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you check if obs-studio-plugins.distroav fails on master?

It does:
```
error: hash mismatch in fixed-output derivation '/nix/store/94f7da1kbblhyqv87njd95lqzyfxmkax-Install_NDI_SDK_v6_Linux.tar.gz.drv':
           likely URL: (unknown)
            specified: sha256-wLXfFzJIiGJ7ZSF8e4UNdQKHxS4z6WSF4qprESKeYD4=
                  got: sha256-8DFPJFRG3vxIi2POtGiazxqWWu79ray3BXG7IWqMwYM=
        expected path: /nix/store/235vy2xpxzy9fsjsi7kadj8bmkpnbhwv-Install_NDI_SDK_v6_Linux.tar.gz
             got path: /nix/store/zxgjdnyhj4pcb4zp6byma5gsrlrqd4bd-Install_NDI_SDK_v6_Linux.tar.gz
error: 1 dependencies of derivation '/nix/store/qa9fx80fqpmy4bcqi9q5xsc2plgkpywc-ndi-6-6.3.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9sq5sh8ndwpvmbyrsxmqvjj98qnlsrhf-distroav-6.1.1.drv' failed to build
```

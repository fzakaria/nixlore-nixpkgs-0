From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aaaaxy: update to 1.8.34 and add Darwin support
Date: Mon, 06 Jul 2026 06:16:27 +0000
Message-ID: <521773.c4889662498@nixpkgs.nixlore.dev>
In-Reply-To: <521773@nixpkgs.nixlore.dev>
References: <521773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521773#issuecomment-4889662498
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still getting a hash mismatch. I'm on `x86_64-linux`, would try setting `proxyVendor = true;`:

```
error: build of '/nix/store/chminy34z6qxrw6ldhzdm65vdz1888zp-aaaaxy-1.7.89-go-modules.drv' on 'ssh://builder@hetzner' failed: hash mismatch in fixed-output derivation '/nix/store/chminy34z6qxrw6ldhzdm65vdz1888zp-aaaaxy-1.7.89-go-modules.drv':
           likely URL: (unknown)
            specified: sha256-H64Gc8L8Wqsil7atQ+xE5VAkykFQOH/xyGLTxpMBTdU=
                  got: sha256-6FGG7UQPO6uFpfLKXkxP+jk3VvpjbkzYOW6e3keSzyc=
        expected path: /nix/store/jd7iahwswk67a16g2j7sw3dgvig26j0i-aaaaxy-1.7.89-go-modules
             got path: /nix/store/qvaysj1dh3i0y3g0lspg80iwk7f72897-aaaaxy-1.7.89-go-modules
```

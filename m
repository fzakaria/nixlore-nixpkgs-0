From: "cakeforcat" <cakeforcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torlink: init at 1.4.1
Date: Tue, 14 Jul 2026 00:11:53 +0000
Message-ID: <537974.c4964088388@nixpkgs.nixlore.dev>
In-Reply-To: <537974@nixpkgs.nixlore.dev>
References: <537974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537974#issuecomment-4964088388
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now libdatachannel seems to have a hash mismatch?
```
error: hash mismatch in fixed-output derivation '/nix/store/h0sq527rsm7mp03r3w4436j2p69z6ffv-source.drv':
           likely URL: (unknown)
            specified: sha256-0Yrp9cZL8JvBD5YZYbJdmPpPSBHTM/5WXNNK/s+GkDI=
                  got: sha256-rr3au3JMqLd/sjNtXtXY2mcuW0CeOgG+Xj2RgEQCWys=
        expected path: /nix/store/ix35pmq1mmgz8ivdnyr3h1sdmy9sg1k4-source
             got path: /nix/store/vcvarzd50sdx2b4x3561g7mx53whni50-source
```

From: "cakeforcat" <cakeforcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torlink: init at 1.4.1
Date: Mon, 13 Jul 2026 13:18:53 +0000
Message-ID: <537974.c4958375073@nixpkgs.nixlore.dev>
In-Reply-To: <537974@nixpkgs.nixlore.dev>
References: <537974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537974#issuecomment-4958375073
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting a hash mismatch for libdatachannel-build-deps:
```
error: hash mismatch in fixed-output derivation '/nix/store/havxn0irdjpdr6cbcjj7qfqhfx4kqhyn-libdatachannel-build-deps.drv':
           likely URL: (unknown)
            specified: sha256-Haj527mURO7NAy3Xms7LEVvAKm314LDP2IeAYFYKMpw=
                  got: sha256-1Rr9ZMugV9ac+EpELJNLei43W8jdxfvnT9/FEyXTrd0=
        expected path: /nix/store/kd1hna62jnbxf2rqrm1377q10snqw1yw-libdatachannel-build-deps
             got path: /nix/store/nq1rngga0k6j2sh50fd1iybq2vb89nh4-libdatachannel-build-deps
```
are there any impurities in the source?

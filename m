From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.gcsfs: 2026.1.0 -> 2026.3.0
Date: Fri, 24 Apr 2026 06:11:42 +0000
Message-ID: <504196.c4311078825@nixpkgs.nixlore.dev>
In-Reply-To: <504196@nixpkgs.nixlore.dev>
References: <504196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504196#issuecomment-4311078825
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly this is now broken:

```
error: hash mismatch in fixed-output derivation '/nix/store/i7w2hm3ly068k5gc2yn8ayc2n87qk2dk-source.drv':
           likely URL: (unknown)
            specified: sha256-eTIAGPin7Ej+aar5ZXATeYfqQJrGnyWfUdBIfq5eq/c=
                  got: sha256-RLh3xFW/0qX5labJeUDsRRmQtnTdkvBS+gzJUJ1IP7k=
        expected path: /nix/store/wf0hkxj1i09h1wi09cr5gpckpi59b0sp-source
             got path: /nix/store/h6y26yjzafs0apr039kwymcqbz936z82-source
error: 1 dependencies of derivation '/nix/store/0is5vd85sywqq7l15na8xc6mn60ngda4-python3.13-gcsfs-2026.3.0.drv' failed to build
```

* https://github.com/fsspec/gcsfs/issues/823

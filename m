From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k2tf: 0.7.0 -> 0.8.0; add install check and update script
Date: Wed, 11 Mar 2026 12:13:40 +0000
Message-ID: <498716.c4038806837@nixpkgs.nixlore.dev>
In-Reply-To: <498716@nixpkgs.nixlore.dev>
References: <498716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498716#issuecomment-4038806837
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a

```
error: hash mismatch in fixed-output derivation '/nix/store/1228cz7bzms9p27w002lx01b9rqdjhgy-k2tf-0.8.0-go-modules.drv':
           likely URL: (unknown)
            specified: sha256-tuq6HsSPw3AdziYtpiTwtXVt2WcperMWLcngcwb8/fQ=
                  got: sha256-h8ph8K/4luTUCkx5X1iakTubF651HblGDN4G1EtSKeE=
        expected path: /nix/store/rn7vg388nz1hwsbzsjlgpgw51xhq9k8d-k2tf-0.8.0-go-modules
             got path: /nix/store/raf7nkjqy624vqk6pwqknip4sj7kbin5-k2tf-0.8.0-go-modules
```

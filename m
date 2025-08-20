From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Wed, 20 Aug 2025 17:11:25 +0000
Message-ID: <429972.c3207328875@nixpkgs.nixlore.dev>
In-Reply-To: <429972@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#issuecomment-3207328875
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ rg bash /nix/store/7hm30llifnv7pn2sa3s5kmdc5myskxf5-lvm2-static-x86_64-unknown-linux-musl-2.03.33
/nix/store/7hm30llifnv7pn2sa3s5kmdc5myskxf5-lvm2-static-x86_64-unknown-linux-musl-2.03.33/nix-support/propagated-build-inputs
1:/nix/store/y14g6gck5jppfpw3b1cihg9irn5r0zf7-libaio-static-x86_64-unknown-linux-musl-0.3.113 /nix/store/6s9c1kcqm1nka0krnda028kb69l154ra-bash-interactive-static-x86_64-unknown-linux-musl-5.3p3-dev
```

Don't ask me why, but somehow bash leaks into propagated-build-inputs on static.

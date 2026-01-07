From: "husjon" <husjon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: 2.8.3 -> 2.8.4
Date: Wed, 07 Jan 2026 21:37:11 +0000
Message-ID: <438573.c3720915821@nixpkgs.nixlore.dev>
In-Reply-To: <438573@nixpkgs.nixlore.dev>
References: <438573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438573#issuecomment-3720915821
X-GitHub-Login: husjon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @bjornfor, I'm getting a hash mismatch when running nixpkgs-review.
Seem like the hash for the nut tarball has changed since your initial commit.


```
error: hash mismatch in fixed-output derivation '/nix/store/csr383f5kkxgfvpa67p3gdw1zh9fpk48-nut-2.8.4.tar.gz.drv':
         specified: sha256-ov5VvC2QtKhI1v+LrDYebRyX+JmlRSGcrXB9F6J/8Sc=
            got:    sha256-ATC6gup58Euk80xSSahZQ5d+/ZhO199q7BpRjVo1lPg=
```

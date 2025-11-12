From: "worldofgeese" <worldofgeese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm
Date: Wed, 12 Nov 2025 19:19:07 +0000
Message-ID: <460725.c3523531244@nixpkgs.nixlore.dev>
In-Reply-To: <460725@nixpkgs.nixlore.dev>
References: <460725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460725#issuecomment-3523531244
X-GitHub-Login: worldofgeese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My local `flake.lock` shows

```json
 108   │     "nixpkgs": {
 109   │       "locked": {
 110 ~ │         "lastModified": 1762844143,
 111 ~ │         "narHash": "sha256-SlybxLZ1/e4T2lb1czEtWVzDCVSTvk9WLwGhmxFmBxI=",
 112 ~ │         "rev": "9da7f1cf7f8a6e2a7cb3001b048546c92a8258b4",
 113 ~ │         "revCount": 892896,
 114   │         "type": "tarball",
 115 ~ │         "url": "https://api.flakehub.com/f/pinned/NixOS/nixpkgs/0.1.892896%2Brev-9da7f1cf7f8a6e2a7cb3001b048546c92a8258
       │ b4/019a7741-1258-7808-8a20-6cf62c2d1dec/source.tar.gz?rev=9da7f1cf7f8a6e2a7cb3001b048546c92a8258b4&revCount=892896"
 116   │       },
 117   │       "original": {
 118   │         "type": "tarball",
 119   │         "url": "https://flakehub.com/f/NixOS/nixpkgs/0.1.0.tar.gz"
 120   │       }
 121   │     },
```

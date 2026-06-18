From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openapv: cache.nixos.org has hash mismatch for aarch64-linux
Date: Thu, 18 Jun 2026 19:34:09 +0000
Message-ID: <533028.c4745488928@nixpkgs.nixlore.dev>
In-Reply-To: <533028@nixpkgs.nixlore.dev>
References: <533028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533028#issuecomment-4745488928
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
> nix store verify --store https://cache.nixos.org/ /nix/store/0mg3mag909yg8pk14cjsppxs2px7iqfv-openapv-0.2.1.2
path '/nix/store/0mg3mag909yg8pk14cjsppxs2px7iqfv-openapv-0.2.1.2' was modified! expected hash 'sha256:1gas028j4n2yial0csbcxzyfswwc8jb58is2x4mrblzx3zx5721y', got 'sha256:1q42a29bjw701v658l1wppj4k8hgvv76b4xxj10dk7c2rzjxp4kw'

> curl -s https://cache.nixos.org/0mg3mag909yg8pk14cjsppxs2px7iqfv.narinfo
StorePath: /nix/store/0mg3mag909yg8pk14cjsppxs2px7iqfv-openapv-0.2.1.2
URL: nar/1q42a29bjw701v658l1wppj4k8hgvv76b4xxj10dk7c2rzjxp4kw.nar.zst
Compression: zstd
FileHash: sha256:1fpzgy06x1fprdffidnnjjy1dm58gxjvih26nyvlgm0aay1j1hig
FileSize: 144430
NarHash: sha256:1gas028j4n2yial0csbcxzyfswwc8jb58is2x4mrblzx3zx5721y
NarSize: 797328
References: 0mg3mag909yg8pk14cjsppxs2px7iqfv-openapv-0.2.1.2 1bdzriipn18184zpwh2lfdabk2gqcgxn-glibc-2.42-61
Deriver: 1lcmlf8gfijqfb47249qwlha4lmvagx2-openapv-0.2.1.2.drv
Sig: cache.nixos.org-1:FsONxUGa/AiJw7Ke1hbEqEKOQjI2vMmNmmdLGW4oC7luUVhFm+ZSMKm+/johD9bTtXsAw2PDtxAMTJUfCzDUAA==
```
Can confirm the cache reports the wrong hash for the pkg.

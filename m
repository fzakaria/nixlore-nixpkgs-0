From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openapv: cache.nixos.org has hash mismatch for aarch64-linux
Date: Thu, 18 Jun 2026 21:10:48 +0000
Message-ID: <533028.c4746163221@nixpkgs.nixlore.dev>
In-Reply-To: <533028@nixpkgs.nixlore.dev>
References: <533028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533028#issuecomment-4746163221
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, here are the two narinfos:

[`openapv`](https://cache.nixos.org/0mg3mag909yg8pk14cjsppxs2px7iqfv.narinfo):
```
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

[`keyutils.lib`](https://cache.nixos.org/5gf7jvhvncp4c0lxjws5cyz33s3fdghj.narinfo):
```
StorePath: /nix/store/5gf7jvhvncp4c0lxjws5cyz33s3fdghj-keyutils-1.6.3-lib
URL: nar/1q42a29bjw701v658l1wppj4k8hgvv76b4xxj10dk7c2rzjxp4kw.nar.zst
Compression: zstd
FileHash: sha256:0939qsk7gf246p8vwj3jmlri3ad0d0dcz20p38xv7dk9nflxw6s7
FileSize: 11158
NarHash: sha256:1q42a29bjw701v658l1wppj4k8hgvv76b4xxj10dk7c2rzjxp4kw
NarSize: 91080
References: 1bdzriipn18184zpwh2lfdabk2gqcgxn-glibc-2.42-61
Deriver: njh7h471lqxhbw8qfl602v7an84xlvfa-keyutils-1.6.3.drv
Sig: cache.nixos.org-1:Pl+M0kWCv5NYxKd6MseILqLhOm4exrkKZMoIwEq7rnIeZBHlvgzvkNnbKqN/fTHiSQXtEc9n5S+GwqVORykZCg==
```

Both `URL:` lines point to the same file - which is the `keyutils.lib` one, and is named after its `NarHash` (`1q42a29b…`). The rest of the info looks right, though.

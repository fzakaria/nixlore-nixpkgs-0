From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: package build is not reproducible
Date: Sun, 23 Nov 2025 23:52:35 +0000
Message-ID: <430225.c3568477977@nixpkgs.nixlore.dev>
In-Reply-To: <430225@nixpkgs.nixlore.dev>
References: <430225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430225#issuecomment-3568477977
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran diffoscope: https://html.cafe/x57fd518d


At least:

```
··GNU··················0x00000014»  NT_GNU_BUILD_ID·(unique·build·ID·bitstring)»   ····Build·ID:·5ee65170ba81a59a840e972ec228fd8202a0b298	3 	··GNU··················0x00000014»  NT_GNU_BUILD_ID·(unique·build·ID·bitstring)»   ····Build·ID:·11c4de3ab03b908506d1071e045a32c2cfd0f59a
```

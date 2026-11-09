From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buckle: add pkg-config and zstd to inputs
Date: Mon, 09 Nov 2026 15:57:27 +0000
Message-ID: <585483.r5828582625@nixpkgs.nixlore.dev>
In-Reply-To: <585483@nixpkgs.nixlore.dev>
References: <585483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585483#pullrequestreview-5828582625
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] builds
- [x] ldd shows libzstd
- [x] runs post-build

> [!NOTE]
> I also noticed that it relies upon a vendored libz. This may break in the future as well.

Thanks!

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>

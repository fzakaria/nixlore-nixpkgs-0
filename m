From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: 3.5.0 -> 3.5.1
Date: Mon, 19 Oct 2026 17:10:57 +0000
Message-ID: <570192.r5575067262@nixpkgs.nixlore.dev>
In-Reply-To: <570192@nixpkgs.nixlore.dev>
References: <570192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570192#pullrequestreview-5575067262
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great:

- [x] `pkgs{,i686Linux,Static,Cross.aarch64-multiplatform}.rsync` all build fine
- [x] `${pkgsStatic.rsync}/bin/rsync -r server:/some/path/ /local/path` copies files (remote uses older rsync)
- [x] `${pkgsStatic.rsync}/bin/rsync -r /local/path/ server:/some/path` copies files (remote uses older rsync)

That's more than I could wish for. Thank you, @cicku, for your contribution!

I still don't know anything about the inner workings of `libidn2` or `libunistring`, but for me, this is good to merge.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>

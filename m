From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ownserver: fix build
Date: Fri, 08 May 2026 20:41:46 +0000
Message-ID: <517215.r4255216258@nixpkgs.nixlore.dev>
In-Reply-To: <517215@nixpkgs.nixlore.dev>
References: <517215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517215#pullrequestreview-4255216258
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Successfully reproduced the `Cargo.lock` patch (minus a few irrelevant bits)
- Upstream PR is https://github.com/Kumassy/ownserver/pull/69 → thanks!
- Verified that the package builds on `x86_64-linux`
- Verified that `ownserver --help` does something on `x86_64-linux`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>

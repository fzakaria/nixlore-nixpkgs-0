From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/documentation: mandb fails to create index cache due to missing file
Date: Mon, 23 Nov 2026 15:32:48 +0000
Message-ID: <542629.c7105734570@nixpkgs.nixlore.dev>
In-Reply-To: <542629@nixpkgs.nixlore.dev>
References: <542629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542629#issuecomment-7105734570
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: This is still [reproducible in CI](https://gitlab.com/engmark/root/-/jobs/18286803987), but not locally. I've temporarily worked around it by [setting `documentation.man.cache.enable = lib.mkForce false;` in CI](https://gitlab.com/engmark/root/-/merge_requests/1317/diffs?commit_id=56c3bca1b2de60d69a159d7a8805912be7375134).

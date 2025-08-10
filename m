From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capnproto: fix fibers on static builds
Date: Sun, 10 Aug 2025 16:18:06 +0000
Message-ID: <432323.r3103677432@nixpkgs.nixlore.dev>
In-Reply-To: <432323@nixpkgs.nixlore.dev>
References: <432323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432323#pullrequestreview-3103677432
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`pkgsStatic.lixPackageSets.git.lix` (as well as the non-musl `lixPackageSets.git.lix` which should be unaffected) also builds on x86_64-linux. Diff looks good as well.

Reviewed-by: alois31 <alois31@users.noreply.github.com>

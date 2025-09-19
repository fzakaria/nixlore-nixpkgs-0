From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] outline: 0.87.3 -> 0.87.4
Date: Fri, 19 Sep 2025 11:30:41 +0000
Message-ID: <444287.c3311842184@nixpkgs.nixlore.dev>
In-Reply-To: <444287@nixpkgs.nixlore.dev>
References: <444287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444287#issuecomment-3311842184
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passthru tests went OOM in the Ofborg CI and when I tried to run locally.

> outline # [ 2268.789332] redis-server invoked oom-killer: gfp_mask=0x140cca(GFP_HIGHUSER_MOVABLE|__GFP_COMP), order=0, oom_score_adj=0

There is also a deprecation warning for an environment setting, but I don't know where it is coming from:

> outline-start[1120]: The environment variable MAXIMUM_IMPORT_SIZE is deprecated and will be removed in a future release. Use FILE_STORAGE_IMPORT_MAX_SIZE instead
__

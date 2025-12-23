From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-git: cannot fetch branch when using `--deepClone`
Date: Tue, 23 Dec 2025 14:30:43 +0000
Message-ID: <473332.c3686853610@nixpkgs.nixlore.dev>
In-Reply-To: <473332@nixpkgs.nixlore.dev>
References: <473332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473332#issuecomment-3686853610
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee I managed to miss your replies here, sorry!

> Can you confirm if this issue is related to `deepClone`?

Yes, or at least I haven't been able to reproduce the behaviour if I'm not specifying `--deepClone`.

> IIUC, it would only be triggered if `--rev` is given a reference instead of a revision.

That matches my understanding too, yes.  I don't quite understand why the problem is only triggered with some repositories when given a branch, but I'm pretty confident it's not an issue if `--rev` is specified as a commit hash.

From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] logseq_2: init at 2.0.2
Date: Thu, 20 Aug 2026 13:46:46 +0000
Message-ID: <516682.c5356763473@nixpkgs.nixlore.dev>
In-Reply-To: <516682@nixpkgs.nixlore.dev>
References: <516682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516682#issuecomment-5356763473
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing: what do you guys think, should the old `logseq` name point to `logseq_2`, `logseq-og` or neither.
By neither I mean that if you try to use `logseq` it will give you an error saying that you need to choose between explicitly using `logseq-og` and `logseq_2`.

If we ever backport this (which might not happen, honestly), I'll keep the stable branch's `logseq` pointing to `logseq-og`.

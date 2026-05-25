From: "keegancsmith" <keegancsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amp-cli: fix build on darwin
Date: Mon, 25 May 2026 07:26:22 +0000
Message-ID: <523458.r4354922440@nixpkgs.nixlore.dev>
In-Reply-To: <523458@nixpkgs.nixlore.dev>
References: <523458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523458#pullrequestreview-4354922440
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Weird, I wonder why this breaks? Maybe hydra has a stricter sandbox than we do in practice on our darwin machines. Either way the explanation of root cause and fix makes sense to me. Tested on my linux and darwin machine and it continues to work.

Reviewed-by: keegancsmith <keegancsmith@users.noreply.github.com>

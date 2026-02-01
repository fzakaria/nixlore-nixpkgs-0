From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitwatch: set pname
Date: Sun, 01 Feb 2026 12:09:27 +0000
Message-ID: <485904.r3735621076@nixpkgs.nixlore.dev>
In-Reply-To: <485904@nixpkgs.nixlore.dev>
References: <485904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485904#pullrequestreview-3735621076
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not sure if that matters much, but I guess it would be nice if `name` contained the version, too? Although that'd be cumbersome to implement treewide with the current signatures of `runCommand*` (as `name` is always required).

Reviewed-by: thunze <thunze@users.noreply.github.com>

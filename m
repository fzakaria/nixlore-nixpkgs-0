From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u2c: init at 2.25
Date: Sun, 29 Nov 2026 21:21:37 +0000
Message-ID: <595085.c7262812769@nixpkgs.nixlore.dev>
In-Reply-To: <595085@nixpkgs.nixlore.dev>
References: <595085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595085#issuecomment-7262812769
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it helps, your commit has no `parent`. Likely what happened is you ammended a commit in a shallow clone, just `git fetch --unshallow`. Pulling is fast if you use https logged into your github acc (otherwise github rate limits and pulling nixpkgs is slow)

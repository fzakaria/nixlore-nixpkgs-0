From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprsysteminfo: upstream fix qt6 dep
Date: Sat, 25 Oct 2025 05:04:44 +0000
Message-ID: <455451.r3379691866@nixpkgs.nixlore.dev>
In-Reply-To: <455451@nixpkgs.nixlore.dev>
References: <455451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455451#pullrequestreview-3379691866
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the correct policy for such cases is not changing from a tag to a rev (which would make it an unstable package) but instead fetching the fix with `fetchpatch` and putting it in `patches` until the fix makes it to a stable release.

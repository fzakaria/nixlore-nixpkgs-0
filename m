From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] build-support/php: improve PHP builder stability
Date: Mon, 22 Dec 2025 11:44:59 +0000
Message-ID: <459254.r3603734601@nixpkgs.nixlore.dev>
In-Reply-To: <459254@nixpkgs.nixlore.dev>
References: <459254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459254#pullrequestreview-3603734601
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One comment, rest looks good, thanks!

Also, what are we doing with 25.11? I see two options:

* freezing the composer version there to not run into similar issues and keep it divergent (means we'd have to do backports by hand for half a year)
* backporting all of these patches (meaning we'd silently break hashes from out-of-tree packages).

Personally, I think the former would be the less risky and thus preferable option. WDYT?

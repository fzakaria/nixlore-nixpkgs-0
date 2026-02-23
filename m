From: "id3v1669" <id3v1669@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add Subserial
Date: Mon, 23 Feb 2026 17:39:37 +0000
Message-ID: <493234.c3946291933@nixpkgs.nixlore.dev>
In-Reply-To: <493234@nixpkgs.nixlore.dev>
References: <493234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493234#issuecomment-3946291933
X-GitHub-Login: id3v1669
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm looking to get this package updating again. I was planning on pushing this change: [Subserial@f2984f3](https://github.com/Subserial/nixpkgs/commit/f2984f3609b7d3a827f9b234c350d1e046c9bb05)

Please, prep proper commit for wayshot update. You didn't change hashes in your commit to the new once, so you didn't really rebuild the package. Unlike `1.3.1`, `1.4.5` requires dependencies. Also I  disabled tests because they were broken, since then they were fixed I believe, so they can be re-enabled. 
If you want to I can update it myself, or just `Add Review` as bot asks to add you as maintainer after you prep commit.

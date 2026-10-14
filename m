From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-beta: drop; firefox-devedition: remove me as maintainer
Date: Wed, 14 Oct 2026 15:04:31 +0000
Message-ID: <567849.c6171449433@nixpkgs.nixlore.dev>
In-Reply-To: <567849@nixpkgs.nixlore.dev>
References: <567849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567849#issuecomment-6171449433
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@twassman You would need a committer to also be a maintainer of firefox-beta[^1]. Maintaining it also requires a routine update period

> Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one committer among the maintainers, who actively reviews, merges and backports updates. This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.

(read this as updates should happen on the same day or the day after release, bi-weekly (or more often)). Honestly (if you ask me), consider if firefox-beta really has the advantages compared to firefox in regard to the maintenance overhead. 

[^1]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package

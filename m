From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.org-publish-rss: init at 0-unstable-2026-01-09
Date: Thu, 05 Mar 2026 11:42:31 +0000
Message-ID: <496860.r3895874472@nixpkgs.nixlore.dev>
In-Reply-To: <496860@nixpkgs.nixlore.dev>
References: <496860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496860#pullrequestreview-3895874472
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

LGTM, thanks for your contribution!

---

FYI, elisp packages on GNU ELPA, Non-GNU ELPA and MELPA will be automatically included in Nixpkgs.  Could you ask upstream if they are willing to publish this package to one of those ELPAs?  If they are, then this package will be added to Nipxkgs in the next [elisp bump][1].  Otherwise, we can merge this PR to manually add this package to Nixpkgs.

This is a soft blocker.

[1]: https://github.com/NixOS/nixpkgs/pull/494565

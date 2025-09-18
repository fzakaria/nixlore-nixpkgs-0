From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freelens: v1.5.3
Date: Thu, 18 Sep 2025 16:17:37 +0000
Message-ID: <444011.c3308377961@nixpkgs.nixlore.dev>
In-Reply-To: <444011@nixpkgs.nixlore.dev>
References: <444011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444011#issuecomment-3308377961
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before I glance at the code:
1. PR and commit titles adhere to the local conventions, which is `SCOPE: CHANGES`. In your case, the correct titles would be `maintainers: add USER` and `freelens: init at 1.5.3`.
2. Speaking of commits, there should only remain two: new maintainer, then new package. In this exact order, so that the older one didn't depend on the newer one! May `git rebase -i` and `git push --force-with-lease` be with you.
3. Do not merge inside PR branches, they must remain linear. Want fresher `master`? just rebase your branch onto a newer commit instead.

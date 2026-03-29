From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pomo: init at 1.2.1
Date: Sun, 29 Mar 2026 04:54:38 +0000
Message-ID: <504259.c4149434649@nixpkgs.nixlore.dev>
In-Reply-To: <504259@nixpkgs.nixlore.dev>
References: <504259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504259#issuecomment-4149434649
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also squash your commits into two (new maintainer, then new package), as new content elements are supposed to be added in one commit _each_ 

and once again, don't merge master to feature, rebase feature on a newer master instead, a linear branch is easier to review commit-by-commit

may `git rebase -i` be with you 🖖

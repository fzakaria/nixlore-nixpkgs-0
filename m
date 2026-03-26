From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glibc: 2.42 -> 2.43
Date: Thu, 26 Mar 2026 13:58:44 +0000
Message-ID: <502924.c4135079763@nixpkgs.nixlore.dev>
In-Reply-To: <502924@nixpkgs.nixlore.dev>
References: <502924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502924#issuecomment-4135079763
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron I recommend to base this on a merge-base of staging and staging-next and then use the "Compare to jobset" of Hydra to spot regressions.

If there are regressions to look at, I'm happy to help.

Thanks a lot for doing that!
I'll give it a review in the upcoming days.

For the future it would be nice if you could leave me a note as a maintainer of pkgs.glibc because doing the exact same work was also on my todo-list, just didn't get to it yet.

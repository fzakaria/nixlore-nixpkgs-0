From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [26.05] matrix-continuwuity: mark as insecure, matrix-continuwuity_latest: init at 26.9.1
Date: Tue, 29 Sep 2026 14:08:34 +0000
Message-ID: <567772.c5891974813@nixpkgs.nixlore.dev>
In-Reply-To: <567772@nixpkgs.nixlore.dev>
References: <567772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567772#issuecomment-5891974813
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not in any way attached to having a `_latest`, it's just that I did not see any harm in doing it, and given the suggestion came from a committer...

The consensus seems to be that we should revert, and I agree with the sentiment. Should we revert *all* of these commits, then cherry-pick the original commits? Does any committer have a suggestion in order to still have a relatively clean history?

I think having the general rule "if it is not trivial to backport, then eat the breaking changes" can apply to continuwuity going forward, especially because of the point Sandro made.

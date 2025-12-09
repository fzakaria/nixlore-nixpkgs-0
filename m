From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flarum: run composer update
Date: Tue, 09 Dec 2025 02:24:30 +0000
Message-ID: <468603.c3629921871@nixpkgs.nixlore.dev>
In-Reply-To: <468603@nixpkgs.nixlore.dev>
References: <468603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468603#issuecomment-3629921871
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've filed #468779 to fix the root cause of this, and verified that the "correct" (i.e. non-WSL) vendorHash (the one you got) is given when this PR is build on top of that PR. I've also updated this PR with the the hash you got.
> 
> Given that the WSL issue is unrelated to this PR, should this PR be merged in its current form?

I think it's fair to merge, the WSL issue is pre-existing  and  was not introduced by this PR. You also filed it separately. Given the CVEs I think security updates shouldn't be blocked and is priority.

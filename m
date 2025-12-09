From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flarum: run composer update
Date: Tue, 09 Dec 2025 02:13:24 +0000
Message-ID: <468603.c3629892052@nixpkgs.nixlore.dev>
In-Reply-To: <468603@nixpkgs.nixlore.dev>
References: <468603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468603#issuecomment-3629892052
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've filed #468779 to fix the root cause of this, and verified that the "correct" (i.e. non-WSL) vendorHash (the one you got) is given when this PR is build on top of that PR. I've also updated this PR with the hash you got.

Given that the WSL issue is unrelated to this PR, should this PR be merged in its current form?

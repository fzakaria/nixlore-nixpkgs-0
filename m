From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: change aliases to warnAliases
Date: Sun, 22 Feb 2026 08:16:43 +0000
Message-ID: <489719.r3836991946@nixpkgs.nixlore.dev>
In-Reply-To: <489719@nixpkgs.nixlore.dev>
References: <489719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489719#pullrequestreview-3836991946
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I dislike the recent trend of eagerly converting aliases to print warnings (here less than a week?). To support stable + unstable users, I think we should continue to have non-warning aliases for at least one release period, so that when a user gets the warning, it becomes *actionable*.

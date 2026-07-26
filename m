From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] dbeaver-bin: 26.0.5 -> 26.1.3
Date: Sun, 26 Jul 2026 07:32:28 +0000
Message-ID: <545847.c5082553209@nixpkgs.nixlore.dev>
In-Reply-To: <545847@nixpkgs.nixlore.dev>
References: <545847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545847#issuecomment-5082553209
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be easier to use [automatically backporting changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automatically-backporting-changes) (see #545868). This way, we can maintain a history of merged PRs that can be properly queried. If you prefer to update the content manually, I would suggest that you cherry-pick multiple commits to ensure the update history is preserved on the main branch.

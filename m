From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datamodel-code-generator: disable failing test
Date: Fri, 13 Mar 2026 22:04:08 +0000
Message-ID: <499597.c4058244661@nixpkgs.nixlore.dev>
In-Reply-To: <499597@nixpkgs.nixlore.dev>
References: <499597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499597#issuecomment-4058244661
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: inline-snapshot has ostensibly fixed this issue upstream in [v0.32.5](https://github.com/15r10nk/inline-snapshot/releases/tag/0.32.5), but I don't know if dealing with those extra 2,000-ish rebuilds (in comparison to just merging this PR) is desirable.

Thanks, just saw the issue was closed! I'm open to both approaches, but I'll leave this PR as it is for now. I have a hunch that not eating the rebuilds will be preferred, but we'll see.

If anyone has strong feelings about this, lmk and I'll update this PR accordingly :)

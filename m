From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] angr-management: 9.2.154 -> 10.0.4
Date: Fri, 09 Oct 2026 21:14:20 +0000
Message-ID: <554851.c6089370320@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851#issuecomment-6089370320
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May be a good idea to rebase against master and see if the situation gets better?

The AnyIO fix from #569174 is currently in staging-next but hasn’t reached master yet, so rebasing onto master won’t bring it in. I’m waiting for that to land, then I’ll rebase and rerun nixpkgs-review.

From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop `resholve` to unblock Python 2.7 removal
Date: Fri, 01 May 2026 07:18:11 +0000
Message-ID: <515180.c4358299462@nixpkgs.nixlore.dev>
In-Reply-To: <515180@nixpkgs.nixlore.dev>
References: <515180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515180#issuecomment-4358299462
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can also be achieved by the PR author of the version update running resholve manually, which would allow all of the Python 2 stuff to be moved to the resolve repo.

This would be dropping quality and increasing overhead in manual work for purely aesthetical reasons.

> Running resholve can probably even be automated in the update script.

But then a working `resholve` should still be reachable from Nixpkgs.

From: "albertonoys" <albertonoys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticktick: fix desktop icon path
Date: Mon, 01 Jun 2026 13:38:08 +0000
Message-ID: <515492.c4593106696@nixpkgs.nixlore.dev>
In-Reply-To: <515492@nixpkgs.nixlore.dev>
References: <515492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515492#issuecomment-4593106696
X-GitHub-Login: albertonoys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm going to request changes to block merging. Both of these path changes go against existing tracking issues to remove absolute paths.
> 
> I suspect something else is going on with your setup if you're still having this issue.

I'll check because that's the only way I could get it to work, closing the PR. 

I did it like these because there are multiple examples that handle the icons in this way. Didn't realize that they were also doing it wrong.

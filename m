From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btop: colour theme resets when older btop is deleted
Date: Fri, 05 Dec 2025 14:21:14 +0000
Message-ID: <460344.c3617122227@nixpkgs.nixlore.dev>
In-Reply-To: <460344@nixpkgs.nixlore.dev>
References: <460344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460344#issuecomment-3617122227
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you _can_ configure themes by name if they are in the (user) theme dir, that's at least described in [aristocratos/btop#443 (comment)](https://github.com/aristocratos/btop/issues/443#issuecomment-1274012592).

Not what I was discussing. I assumed that the program will try to overwrite your config - and you'd have to stop that - but btop seems to handle it fine (not overwriting).

Your patch for only writing the theme name works on its face, but has some issues, I'll review [the PR](https://github.com/aristocratos/btop/pull/1390) directly.

From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: add missing dependencies for old editors
Date: Wed, 29 Oct 2025 04:40:07 +0000
Message-ID: <456458.c3459601958@nixpkgs.nixlore.dev>
In-Reply-To: <456458@nixpkgs.nixlore.dev>
References: <456458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456458#issuecomment-3459601958
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the main downside i see of re-adding is that if Gconf2 breaks again, it breaks the whole package, and it's not as simple to remove libraries as is to add them. ideally we would want to make it work without it.

tbh reverting that commit is about the same as this PR (a revert commit is just a commit with a specific message), the main benefit is that it's a bit more traceable to mention the prior commit in the revert, plus it keeps the 2019 deps together in the code

From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: 4.32c -> 4.34c
Date: Fri, 10 Oct 2025 16:28:05 +0000
Message-ID: <450573.c3391063752@nixpkgs.nixlore.dev>
In-Reply-To: <450573@nixpkgs.nixlore.dev>
References: <450573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450573#issuecomment-3391063752
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! You might be right that it's good to pin LLVM. It was unpinned in the past because afl++ supported quite a range but it's probably good to pin it again, and maybe also pass it through.

Was already reading through the afl++ diff the other day but glad you were quicker. It looks a bit weird (first we replace it somewhere and then match on what we did replace) but I feel it's fine to do it like this.

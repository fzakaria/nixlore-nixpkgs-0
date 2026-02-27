From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Fri, 27 Feb 2026 15:37:33 +0000
Message-ID: <491086.c3973601073@nixpkgs.nixlore.dev>
In-Reply-To: <491086@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#issuecomment-3973601073
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry you got berated over the update script. IMO I would disregard `qzylinra`'s comments as they are subjective and lack clear steps to resolve:

https://github.com/NixOS/nixpkgs/blob/eae0a95e83a3eade67e15aff52c3925493964394/CONTRIBUTING.md?plain=1#L825-L854


I think the script looks fine, and in any case, I personally don't think the code quality of the update script matters much, since it's "one-off" code that doesn't affect the build itself or the general maintainability of the package. Any optimizations can come in later PRs, the main thing is making sure the packaging code is in accordance with nixpkgs guidelines.

I don't have merge access myself, but in any case, dart packages are usually quite nasty to figure out and your efforts here are appreciated 🙂

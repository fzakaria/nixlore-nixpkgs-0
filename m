From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bootstrap rust
Date: Thu, 04 Jun 2026 22:41:08 +0000
Message-ID: <528074.c4626629530@nixpkgs.nixlore.dev>
In-Reply-To: <528074@nixpkgs.nixlore.dev>
References: <528074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528074#issuecomment-4626629530
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pyrox0 takes ~5-7 minutes per rust version on my machine. Was not fully loaded due lots of single threaded workload. The bootstrap versions are minimized

Including the version built by mrustc and the final version? I've talked with others and they're seeing short times on intermediate builds, but the first and last builds take 5+ hours just on their own. And again, this doesn't consider the chain length increase if it drifts further from most recent rust versions, as well as the LLVM version support. Can you answer all the questions I have, along with @winterqt 's question, in a single comment?

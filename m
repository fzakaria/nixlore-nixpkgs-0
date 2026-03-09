From: "tennysontbardwell" <tennysontbardwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rWrapper: makeWrapper too slow for many packages
Date: Mon, 09 Mar 2026 14:39:09 +0000
Message-ID: <497990.c4024258875@nixpkgs.nixlore.dev>
In-Reply-To: <497990@nixpkgs.nixlore.dev>
References: <497990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497990#issuecomment-4024258875
X-GitHub-Login: tennysontbardwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. `makeWrapper` is older, more common, and probably more interpretable. It's understandable to use it, especially before someone complains. Like I said, please consider making `makeBinaryWrapper` the default---since it feel much less hacky and has performance benefits---but I trust your judgement. It's easy to override, so I'm personally not effected by your decision.

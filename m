From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kitty-0.42.2 broken by #446758
Date: Mon, 29 Sep 2025 07:14:45 +0000
Message-ID: <446894.c3345386316@nixpkgs.nixlore.dev>
In-Reply-To: <446894@nixpkgs.nixlore.dev>
References: <446894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446894#issuecomment-3345386316
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by a change in fish 0.41.0, see https://fishshell.com/docs/current/relnotes.html#:~:text=set%20%2DUa%20fish_features-,no%2Dquery%2Dterm,-and%20restarting%20fish.

(if text fragments don't work in your browser, look for no-query-term in that page)

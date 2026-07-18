From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: add setup hook and helper functions
Date: Sat, 18 Jul 2026 02:41:02 +0000
Message-ID: <542443.c5009550366@nixpkgs.nixlore.dev>
In-Reply-To: <542443@nixpkgs.nixlore.dev>
References: <542443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542443#issuecomment-5009550366
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, there's definitely an issue with tests, `kalamine` encodes the creation date in the files, thus the sums started to fail after midnight (except for the fact that some were cached, which caused a false positive).

I thought derivations were always evaluated with time set to epoch 0 ?

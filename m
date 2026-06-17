From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xquartz: Fix (nontrusted) X forwarding and crashloop
Date: Wed, 17 Jun 2026 01:39:19 +0000
Message-ID: <532397.c4725127083@nixpkgs.nixlore.dev>
In-Reply-To: <532397@nixpkgs.nixlore.dev>
References: <532397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532397#issuecomment-4725127083
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, nevermind my patch reference. If we're dealing with sockaddr, it won't work for that, so that whole assumption is moot now. Looks like we're on the same page though, and I see you got that gate in. So I think that's the best we're going to get with this one.

Just one little ask since we're touching XQuartz anyway, the --replace flags in the install phase are old convention. Do we want to just bump those to --replace-fail?

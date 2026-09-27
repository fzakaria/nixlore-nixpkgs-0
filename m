From: "karaolidis" <karaolidis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rpcbind: declare rpc user unconditionally to break recursion
Date: Sun, 27 Sep 2026 21:21:32 +0000
Message-ID: <540058.c5859936122@nixpkgs.nixlore.dev>
In-Reply-To: <540058@nixpkgs.nixlore.dev>
References: <540058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540058#issuecomment-5859936122
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ughhhhh... I get the change and I get that it is good, but does that mean all the modules that declare users need to be like this, not just rpcbind? Maybe there's a better way...

I am pretty sure that this is indeed the case, and that this was the reason `enable` became a thing in the first place. I can't really think of a better way that avoids a cycle.

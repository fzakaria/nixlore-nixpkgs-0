From: "savedra1" <savedra1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipse: 1.1.0 -> 1.2.1
Date: Mon, 30 Mar 2026 20:49:09 +0000
Message-ID: <484504.c4158088268@nixpkgs.nixlore.dev>
In-Reply-To: <484504@nixpkgs.nixlore.dev>
References: <484504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484504#issuecomment-4158088268
X-GitHub-Login: savedra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Assuming this is only due to missing deps from the `nixpkgs-review-gh` local run? As the package builds succeeded the PR CI checks.
> 
> I hasn't started actually. And only `clipse` will be built, not `clipse-x11` (which is failing).

It looks like the build runtimes are missing the cmake libs required for `clipse-x11`?  Would expect `clipse-x11` to fail on Darwin also. 

The clipse documentation explains  what dependencies users will need if building on X11, e.g. with `go build -o clipse -tags linux`.

From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.submoduleWith: add `apply` option
Date: Fri, 05 Jun 2026 15:49:25 +0000
Message-ID: <528474.c4633228404@nixpkgs.nixlore.dev>
In-Reply-To: <528474@nixpkgs.nixlore.dev>
References: <528474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528474#issuecomment-4633228404
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worth noting. With apply after merge the result may deviate from type, this was true in mkOption as well.
but an anti-pattern there.

I'm not sure how type-merging works for submodules in detail top of my head.
Might be worth adding a test?

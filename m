From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: fix build
Date: Mon, 01 Sep 2025 17:43:36 +0000
Message-ID: <438551.c3243004038@nixpkgs.nixlore.dev>
In-Reply-To: <438551@nixpkgs.nixlore.dev>
References: <438551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438551#issuecomment-3243004038
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Versioned attributes are not allowed in python-packages.nix
> 
> `python-packages.nix` indeed contains versioned attributes:

Yes, there are some exceptions, notably for build time dependencies. But there is no reason introduce a new one in this case.

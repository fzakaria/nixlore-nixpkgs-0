From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: unbreak packages on darwin (1/8)
Date: Tue, 01 Dec 2026 09:55:57 +0000
Message-ID: <596021.c7307418657@nixpkgs.nixlore.dev>
In-Reply-To: <596021@nixpkgs.nixlore.dev>
References: <596021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596021#issuecomment-7307418657
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any details? how did you test they aren't broken anymore? did you build them, tested functionality?
> I'm all in favor of fixing darwin builds, but I'm cautious of just removing the broken without debugging to make sure it just magically fixed itself.
> 
> Your nixpkgs-review-gha didn't build on darwin so it doesn't say much. I've started a new one with darwin included.

Remote review is waiting for available Darwin runner.
And yes,I ran review locally and verified the binary output valid, like --version or --help.

From: "ThePhoenix44" <ThePhoenix44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 8.2.4133.94 -> 8.2.4133.96
Date: Sat, 31 Oct 2026 16:25:23 +0000
Message-ID: <581068.c6546043241@nixpkgs.nixlore.dev>
In-Reply-To: <581068@nixpkgs.nixlore.dev>
References: <581068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581068#issuecomment-6546043241
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ThePhoenix44 I've noticed that your commits are merge commits and have an enormous number of parents, for example here I see 48 parents: https://github.com/NixOS/nixpkgs/commit/99b2000f2b22dcf9f6ad012b1f85db5f44b4e25d
> 
> 
> 
> Is there a reason why? Perhaps some tooling you may use is misconfigured?

I'm really sorry for the inconvenience caused. 

Thank you for taking the time to highlight this - as it was indeed a misconfiguration on my end. 

It turns out shallow clones + jujutsu are only "kind of" supported.. I'll make sure I don't repeat that in future.

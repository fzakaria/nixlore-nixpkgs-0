From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: automatically add testVersion where possible
Date: Tue, 23 Nov 2021 19:38:07 +0000
Message-ID: <144503.c977073064@nixpkgs.nixlore.dev>
In-Reply-To: <144503@nixpkgs.nixlore.dev>
References: <144503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144503#issuecomment-977073064
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Passing the package back in gets problematic when overriding. Just a simple override will cause the passthru to still use the original version. You will have to call the function also with the updated package.
> 
> We do this in some cases, but it's not very nice. Let's not add it when it is not absolutely necessary.

It seemed to be the preferred way to add versionTest, but you're saying it isn't? I understand why, but what is the alternative? Wrapping the whole thing in `let self = ... in self`? Seems like overkill to me as well...

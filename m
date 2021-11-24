From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: automatically add testVersion where possible
Date: Wed, 24 Nov 2021 11:58:05 +0000
Message-ID: <144503.c977809074@nixpkgs.nixlore.dev>
In-Reply-To: <144503@nixpkgs.nixlore.dev>
References: <144503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144503#issuecomment-977809074
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wrapping the whole thing in let self = ... in self? Seems like overkill to me as well...

Yes, but as far as I can tell it would be the preferred option. It's indeed a hassle though.

> It seemed to be the preferred way to add versionTest, but you're saying it isn't? I understand why, but what is the alternative? 

What you suggested. At least, that is my view on it.

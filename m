From: "ckoehler" <ckoehler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.aider-chat
Date: Mon, 25 Aug 2025 19:11:09 +0000
Message-ID: <425560.c3221428624@nixpkgs.nixlore.dev>
In-Reply-To: <425560@nixpkgs.nixlore.dev>
References: <425560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425560#issuecomment-3221428624
X-GitHub-Login: ckoehler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can make a new issue if this one doesn't work. 

I tried ignoring the sample code, and the tests still fail because of: 
`E       AttributeError: 'tree_sitter.Query' object has no attribute 'captures'`

EDIT: I guess I missed that this is an upstream issue: https://github.com/Aider-AI/aider/issues/4354
EDIT2: But that was you, and it looked fixed? Sorry, I'm confused again 😅 
EDIT3: Maybe we need [this](https://github.com/NixOS/nixpkgs/pull/425432) to land first?
EDIT4: Hm actually looks like the [previous PR](https://github.com/NixOS/nixpkgs/pull/425990) was clobbered, the patch no longer exists on [master](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/ai/aider-chat), reverted by [this commit](https://github.com/NixOS/nixpkgs/commit/b6554c9f0eafd8248986e43ae646c344631be30b).

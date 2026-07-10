From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: Add deep options merging to deferredModule
Date: Fri, 10 Jul 2026 14:10:21 +0000
Message-ID: <540333.c4936195379@nixpkgs.nixlore.dev>
In-Reply-To: <540333@nixpkgs.nixlore.dev>
References: <540333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540333#issuecomment-4936195379
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a concrete use-case where one would need this?

I have dendritic config and I use deferred modules in it. E.g. I have a line like this in my config (`each.host` is a deferred module):
```nix
each.host.options.nixos = ...
```
I noticed that submodules support deep options, and I think the situation is very much alike with deferred modules.

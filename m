From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: Add deep options merging to deferredModule
Date: Fri, 10 Jul 2026 14:15:20 +0000
Message-ID: <540333.c4936237349@nixpkgs.nixlore.dev>
In-Reply-To: <540333@nixpkgs.nixlore.dev>
References: <540333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540333#issuecomment-4936237349
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not really "needed", but the same is true about deep options merging for submodules. It's a shorthand syntax.
Although with `shorthandOnlyDefinesConfig = true` deep options for submodule let one write (assuming `foo` is a submodule):
```nix
options.foo.bar = ...
```
instead of
```nix
foo = _: {
  options.bar = ...
}
```
So in this case submodule shorthand is extra useful.

From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs: remove optional builtins prefixes from prelude functions
Date: Tue, 30 Sep 2025 19:13:52 +0000
Message-ID: <447404.c3353474939@nixpkgs.nixlore.dev>
In-Reply-To: <447404@nixpkgs.nixlore.dev>
References: <447404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447404#issuecomment-3353474939
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anything that uses `./.` as `src` will get an unintentional rebuild with refactoring.

Off topic, I know, but I thought we'd done treewides in the past to wrap such `src`s with `filterSource` (or one of its abstractions)? _(EDIT: I see you in fact linked to one of those!)_ I wonder if this is something we could enforce with nixpkgs-vet?

Also: did the [issues](https://github.com/NixOS/nixpkgs/pull/369694) with `lib.fileset` ever get resolved so that _that_ can be used again in nixpkgs?

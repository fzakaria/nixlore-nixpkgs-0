From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: add `ignoredCompletionPackages` option
Date: Tue, 10 Feb 2026 18:00:45 +0000
Message-ID: <488867.c3879834442@nixpkgs.nixlore.dev>
In-Reply-To: <488867@nixpkgs.nixlore.dev>
References: <488867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488867#issuecomment-3879834442
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess I'm not considering other modules in nixpkgs wanting to add extra completion packages, and not just an end user.

There isn't a single module that does that, and there is no reason for them to. Completions always come from packages (which the modules presumably install, or can create in special cases).

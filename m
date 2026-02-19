From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: set provider configuration to initrc
Date: Thu, 19 Feb 2026 16:54:24 +0000
Message-ID: <487390.c3928504005@nixpkgs.nixlore.dev>
In-Reply-To: <487390@nixpkgs.nixlore.dev>
References: <487390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487390#issuecomment-3928504005
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think besides reverting this PR, the only fix is to put each provider in its own derivation.

I can think of other solutions though, like inlining the code. `generateProviderRc` is a bad abstraction with the `placeholder out` a footgun. I wanted to avoid the revert but there are too many things that seem wrong at the moment that I would prefer to address first. So le'ts revert. I seem to remember it was possible to revert from github's UI but I can t find it anymore ? 
gotta do it the old way then.

EDIT: found the button

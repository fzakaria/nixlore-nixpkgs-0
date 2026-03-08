From: "quickdudley" <quickdudley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-functional-tests: test failure: local-overlay-store - nix-functional-tests:stale-file-handle
Date: Sun, 08 Mar 2026 22:05:35 +0000
Message-ID: <496466.c4020112899@nixpkgs.nixlore.dev>
In-Reply-To: <496466@nixpkgs.nixlore.dev>
References: <496466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496466#issuecomment-4020112899
X-GitHub-Login: quickdudley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case the failing derivation is a dependency of nix rather than lix. I don't know why it's trying to build nix - I have enabled the option to use lix as my primary nix implementation and I also have overrides on several packages that normally depend on nix to make them depend on lix instead.

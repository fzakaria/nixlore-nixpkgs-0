From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo-runner: init
Date: Wed, 01 Jul 2026 14:56:57 +0000
Message-ID: <529621.c4856613733@nixpkgs.nixlore.dev>
In-Reply-To: <529621@nixpkgs.nixlore.dev>
References: <529621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621#issuecomment-4856613733
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @emilylange were you able to progress on this PR? I've been running your module and everything is running just fine on `podman`-based environment!

@ratsclub Thanks for testing!

I haven't decided what to make of https://github.com/NixOS/nixpkgs/pull/529621#discussion_r3414002735 yet and the nixpkgs Forgejo team situation is still a bit fuzzy.

There is also https://code.forgejo.org/forgejo/runner/pulls/1571 which added yet another way to specify runner labels. We probably want to extend the module to support that too.

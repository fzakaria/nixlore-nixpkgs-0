From: "tecosaur" <tecosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add secretSettings option
Date: Sat, 04 Oct 2025 09:31:13 +0000
Message-ID: <448238.c3368069209@nixpkgs.nixlore.dev>
In-Reply-To: <448238@nixpkgs.nixlore.dev>
References: <448238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448238#issuecomment-3368069209
X-GitHub-Login: tecosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option, that doesn't need JQ at runtime, could be to have a free-form `secretSettings` like `settings`, and merge it with `settings` during nix evaluation, but replacing the values with stubs that `replace-secret` (or similar) uses.

> Anyway, it's not nice that nobody made their own PR addressing https://github.com/NixOS/nixpkgs/issues/369379 but now people complain about my solution.

When I've made an issue about this and shared code I've written to address this, I think it's perfectly reasonable for me to have feedback on a proposed approach. That I have a critique does not mean that I do not appreciate you spinning up a PR.

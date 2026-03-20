From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Fri, 20 Mar 2026 22:04:26 +0000
Message-ID: <500971.c4101184855@nixpkgs.nixlore.dev>
In-Reply-To: <500971@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#issuecomment-4101184855
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc I moved the tests into the docstrings so they're easier to read (to me), renamed `discover_...` and `enumerate_...`, and changed one of the tests so that `guest \neq host` which is now failing (as in the output didn't match what I expected, I'm yet to reflect if my expectations are wrong)

I expect that we squash prior to merging, and we can abstain from force-pushing until then as to avoid more conflicts.

EDIT: I am open to simply prohibiting some non-trivial cases of `guest != host`. I'm not focused enough right now to judge if this would be one of such situations

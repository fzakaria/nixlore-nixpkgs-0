From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromium: implementing chromium browser/prefs via options
Date: Tue, 09 Dec 2025 15:06:58 +0000
Message-ID: <467869.r3557954225@nixpkgs.nixlore.dev>
In-Reply-To: <467869@nixpkgs.nixlore.dev>
References: <467869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467869#pullrequestreview-3557954225
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Given that i am no good at nix but im willing to learn/contribute and make this better for everyone so here's a fresh start from my side.

This is great to hear, but please note that this might not be the greatest experience to start contributiing to nixpkgs. I don't want to discourage you, but I won't be the fastest to respond here and this is a particularly messy module, as mentioned before.
Contributing to nixpkgs by doing a few easy version bumps, adding yourself as maintainer to packages you care about, and maybe even touching some other modules will surely be less frustrating with likely significantly better feedback loop cycles.

To quote my review/comment from <https://github.com/NixOS/nixpkgs/pull/394028#pullrequestreview-3512175918>:

> We should focus on implementing #268834 for `brave` first, and then arguably do the same for `google-chrome`. There will be breaking changes, for sure. But moving `brave` and potentially `google-chrome` out of `programs.chromium` and into their own `programs.brave` and `programs.google-chrome` or whatever, is needed to solve on of the fundamental issues this module has.

Can we please work towards implementing #268834 first?

Marking as draft until then.

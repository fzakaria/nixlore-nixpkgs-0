From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Fri, 19 Sep 2025 20:37:16 +0000
Message-ID: <444420.r3247038763@nixpkgs.nixlore.dev>
In-Reply-To: <444420@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#pullrequestreview-3247038763
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree with the removal of the previous advice. Breaking earlier is better, and while it causes some issues for users, they're good issues to have -- the "merge conflict" metaphor is well-chosen.

What needs more substantiation and advice, in my view, is the "but what if libbar_2 is needed?" question. That very well may be done in a separate PR, but I'm writing it up here.

Too many derivations experience temporary breakage as a result of a version bump then end up pinning older versions for years to sometimes _decades_. That's the case whether the pinning is done in `all-packages.nix`, whether it's done in an override, or whether it's done by adjusting the inputs in the callPackage style.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>

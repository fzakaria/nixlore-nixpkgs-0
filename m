From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: drop packages unmaintained upstream
Date: Fri, 02 Jan 2026 02:12:13 +0000
Message-ID: <476061.c3704333055@nixpkgs.nixlore.dev>
In-Reply-To: <476061@nixpkgs.nixlore.dev>
References: <476061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476061#issuecomment-3704333055
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great!

I would prefer more bulk PRs over adding more to this one: smaller PRs are easier to review.

I didn't comment on this because it's not worth your time to have you go back and fix it on this PR, but two nits about the alias/error messages for those future PRs:
* The first letter of the names of months should be capitalized (e.g. "September")
* Ideally the messages would specify that the package is being dropped because *upstream* maintenance is lacking (as opposed to Nixpkgs maintainenence). Just saying "it has been unmaintained upstream" instead of "it has been unmaintained" would be perfect.

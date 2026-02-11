From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] generate-answer-file: init at 2.2
Date: Wed, 11 Feb 2026 14:47:34 +0000
Message-ID: <489390.r3785201291@nixpkgs.nixlore.dev>
In-Reply-To: <489390@nixpkgs.nixlore.dev>
References: <489390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489390#pullrequestreview-3785201291
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, welcome to Nixpkgs !

A few additional issues with this PR that I couldn't put in the review:
- Remove your comments, they don't add any context here
- Need to separate into 2 commits: `maintainers: add Cairnstew` and `generate-answer-file: init at 2.2`
- Try building your derivation with `nix build .#generate-anwser-file` before making a PR, currently it doesn't build, so not sure how you "ran nixpkgs-review and tested basic functionality"
- Run `nix fmt`, we can't merge unformatted code in nixpkgs

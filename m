From: "x7c2d" <x7c2d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/polkit: add `packages` option
Date: Wed, 20 May 2026 21:32:57 +0000
Message-ID: <481862.c4502822011@nixpkgs.nixlore.dev>
In-Reply-To: <481862@nixpkgs.nixlore.dev>
References: <481862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481862#issuecomment-4502822011
X-GitHub-Login: x7c2d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further reflection I think I should just be patient and wait until this PR gets merged.

> Validation of polkit rule files would be nice, though doing that is somewhat more complicated. Maybe just some JS linter?

At the easier end yes. Or a more involved (and hacky) approach would be to "mock" the rules API (it's quite small) in Javascript and test whether the rules conform to the API. Of course this wouldn't test whether actions, groups, etc. are valid. While waiting for this PR I'll explore this validation side a bit more.

From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: Systemd unit-linking script rewrite for 60x speedups
Date: Sun, 12 Apr 2026 13:23:28 +0000
Message-ID: <479442.r4095075053@nixpkgs.nixlore.dev>
In-Reply-To: <479442@nixpkgs.nixlore.dev>
References: <479442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479442#pullrequestreview-4095075053
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There is common issues/obvious like ci failing that needs to be fixed before a merge can happen. It should be a simple `nix fmt` or removing the white space manually. Please see this for more info if you don't know what to do: [NixOS/nixpkgs?tab=contributing-ov-file#ci-failed-or-got-stuck-on-my-pr-what-do-i-do](https://github.com/NixOS/nixpkgs?tab=contributing-ov-file&rgh-link-date=2026-04-12T09%3A12%3A00Z#ci-failed-or-got-stuck-on-my-pr-what-do-i-do)

From the rest of the obvious stuff, the diff looks good for the rust code, haven't looked at the go code yet. Also about the stance to use rust or go, I personally think it would be best for/promoting contributions, the experience that systemd maintainers already have and be great to the better maintenance in nixpkgs to continue with the rust version but you don't have to agree and I would like some others to comment if we should go with the rust option.

From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: enforce Automation/AI policy for commit attribution
Date: Thu, 24 Sep 2026 01:56:54 +0000
Message-ID: <566358.r5298653184@nixpkgs.nixlore.dev>
In-Reply-To: <566358@nixpkgs.nixlore.dev>
References: <566358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566358#pullrequestreview-5298653184
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of nits/ideas.

Bigger picture, I think using the blocking-review pattern like the `check.yml / commits` job seems preferable. That way, we don't run into issues with isaacs/github#361 (which does still seem to be an issue).

If we do decide to go that route, the things I posted about using the nixpkgs-ci app will need to change to a newly created app; otherwise there'd be problems with multiple jobs making multiple reviews with the same account.

From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-spice: format
Date: Fri, 25 Jul 2025 18:36:08 +0000
Message-ID: <428350.c3119936567@nixpkgs.nixlore.dev>
In-Reply-To: <428350@nixpkgs.nixlore.dev>
References: <428350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428350#issuecomment-3119936567
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose we could change the name of the required job again, at the expense of annoying people a bunch.

Neat trick! Wouldn't a merge queue also annoy a bunch of people in this scenario? That is, the annoying thing we did is changing the formatter. Merge queue/living with stale checks/proactively "expiring" stale checks are all just various ways of shifting that pain around.

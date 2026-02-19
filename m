From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add warning for `x86_64-darwin` deprecation
Date: Thu, 19 Feb 2026 20:55:29 +0000
Message-ID: <492100.r3828427041@nixpkgs.nixlore.dev>
In-Reply-To: <492100@nixpkgs.nixlore.dev>
References: <492100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492100#pullrequestreview-3828427041
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NixOS/nixpkgs-ci I understand that all changes to the `ci` directory should generally be backported, but I’m unclear on how we’ll want to handle this

Yes, we definitely want to keep the `ci` tree in-sync across supported branches. Where possible, we also want CI to _run_ the same on all branches. But where that doesn't make sense, I suppose we could use version predicates?

Comments on the relevant CI code below.

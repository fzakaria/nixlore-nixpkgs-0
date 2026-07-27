From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github: Bump actions/checkout from 6.0.3 to 7.0.1
Date: Mon, 27 Jul 2026 21:34:29 +0000
Message-ID: <545205.c5097068697@nixpkgs.nixlore.dev>
In-Reply-To: <545205@nixpkgs.nixlore.dev>
References: <545205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545205#issuecomment-5097068697
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why dependabot opened 7.0.0 and 7.0.1 bumps separately, but the earlier PR already discussed this: https://github.com/NixOS/nixpkgs/pull/533268

TL;DR we can bump to v7 if we can identify all affected workflows and add `allow-unsafe-pr-checkout: true` to their checkout step.

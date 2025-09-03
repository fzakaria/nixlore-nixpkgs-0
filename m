From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich.geodata: Frequent hash mismatches
Date: Wed, 03 Sep 2025 00:50:52 +0000
Message-ID: <433846.c3247267417@nixpkgs.nixlore.dev>
In-Reply-To: <433846@nixpkgs.nixlore.dev>
References: <433846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433846#issuecomment-3247267417
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would recommend opening a PR for easier discussion on your approach.

Now that #437776 is ready let's actually wait with that.

> [@dotlambda](https://github.com/dotlambda) [This](https://github.com/dotlambda/nixpkgs/compare/immich...ldare373:nixpkgs:immich?expand=1) should solve the issue, does it look OK to you?

Sure, though I don't see a reason to specify `sources.hash` in `let`.

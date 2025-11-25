From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: clean up 'meta = with' pattern
Date: Tue, 25 Nov 2025 04:07:11 +0000
Message-ID: <443046.c3573698596@nixpkgs.nixlore.dev>
In-Reply-To: <443046@nixpkgs.nixlore.dev>
References: <443046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443046#issuecomment-3573698596
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked ~half of remaining pattern occurrences and all of them had a good explanation for why they were not picked up by automation (mostly just actual usage of functions from `lib` that we'll clean up manually). I got tired so I haven't checked all.

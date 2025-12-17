From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix 'latest' where SDK level is not an int
Date: Wed, 17 Dec 2025 21:17:26 +0000
Message-ID: <470569.c3667205582@nixpkgs.nixlore.dev>
In-Reply-To: <470569@nixpkgs.nixlore.dev>
References: <470569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470569#issuecomment-3667205582
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> arrays

This is why we have the `latest` key in repo.json. Is that not sufficient? Google can often release chronologically new versions that one would not want to use as latest.

(One other option, which is close to how I implemented it, is to sort the version options from Nix and pick the last N from that list).

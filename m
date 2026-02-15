From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: simplify arguments & explain --shared & --static
Date: Sun, 15 Feb 2026 09:40:45 +0000
Message-ID: <490608.c3904006235@nixpkgs.nixlore.dev>
In-Reply-To: <490608@nixpkgs.nixlore.dev>
References: <490608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490608#issuecomment-3904006235
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm in favor of this but we have to check if the remaining `zlib.static` usages can be safely removed.

Correct. I forgot about them. They should be easily fixed too on branch `master` - I will push 2-3 PRs and ask for your review.

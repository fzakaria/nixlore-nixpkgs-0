From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk11{, -headless}: fix UB in markOop
Date: Wed, 17 Jun 2026 16:58:24 +0000
Message-ID: <532394.c4733108491@nixpkgs.nixlore.dev>
In-Reply-To: <532394@nixpkgs.nixlore.dev>
References: <532394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532394#issuecomment-4733108491
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With elasticsearch from this PR (built via nixpkgs-review), I was able to run the integration tests I mentioned in #526834 to completion, so I agree that the bug is fixed.

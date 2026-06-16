From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Tue, 16 Jun 2026 18:32:34 +0000
Message-ID: <532071.c4722061158@nixpkgs.nixlore.dev>
In-Reply-To: <532071@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#issuecomment-4722061158
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PatrickDaG agreed with your larger points, happy to put the env var behind a (26.11? 26.05?) gate.

I'll copy the structure of another secrets-injection that's fine, was avoiding doing that as we only had 1 secret but it sounds very viable that more would come down the pipe.

Might take me a few days to remediate/refactor.

From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream-plugins: Use `finalAttrs` pattern, fix `meta.changelog`
Date: Sun, 27 Sep 2026 21:56:56 +0000
Message-ID: <510073.r5332268020@nixpkgs.nixlore.dev>
In-Reply-To: <510073@nixpkgs.nixlore.dev>
References: <510073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510073#pullrequestreview-5332268020
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I still don't like the mutual dependency here.
Since buildstream is only needed for tests, break the cycle by running the tests in a separate derivation (ex. `passthru.tests.<name> = ...`).

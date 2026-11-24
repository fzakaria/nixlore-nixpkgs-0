From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: 3.2.1 -> 3.2.2
Date: Tue, 24 Nov 2026 13:50:49 +0000
Message-ID: <592385.c7133423869@nixpkgs.nixlore.dev>
In-Reply-To: <592385@nixpkgs.nixlore.dev>
References: <592385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592385#issuecomment-7133423869
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This patch release fixes a remote code execution vulnerability ([GHSA-g297-gc38-5wjr](https://github.com/plausible/analytics/security/advisories/GHSA-g297-gc38-5wjr))

> `GET /api/plugins/v1/goals` and `GET /api/plugins/v1/shared_links` take `after` and `before` cursors from the client and decode them without checking that the server issued them. A crafted cursor can lead to code execution as the user running Plausible.

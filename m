From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-26.05] pocket-id: 2.9.0 -> 2.12.0
Date: Fri, 07 Aug 2026 00:13:10 +0000
Message-ID: <541751.c5210219744@nixpkgs.nixlore.dev>
In-Reply-To: <541751@nixpkgs.nixlore.dev>
References: <541751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541751#issuecomment-5210219744
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gepbird I notice during tests there is some FAIL logs, not sure if it is expected, just wanted to let you know [phanirithvij/nixpkgs-review-gha/actions/runs/31077723507/job/92539367232#step:6:2898](https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/31077723507/job/92539367232#step:6:2898)

Good catch!

Fix is at https://github.com/NixOS/nixpkgs/pull/550047, it was nothing harmless (at from pocket id's perspective, not sure about go).

From: "Arun0A" <Arun0A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.eve: 2.2.5 -> 2.3.1
Date: Fri, 20 Mar 2026 14:57:13 +0000
Message-ID: <501644.c4098690844@nixpkgs.nixlore.dev>
In-Reply-To: <501644@nixpkgs.nixlore.dev>
References: <501644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501644#issuecomment-4098690844
X-GitHub-Login: Arun0A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the upstream changes [eve/compare/v2.2.5...v2.3.0](https://github.com/pyeve/eve/compare/v2.2.5...v2.3.0) for this PR,

upstream changes mainly inlcude `optimize_pagination_for_speed`, MongoDB query/write options, and some doc updates.

It builds successfully with no new dependencies, and the existing tests in `passthru.tests` should cover the API behaviour.

lgtm from a packaging and update perspective.

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/immich: add support for VectorChord
Date: Wed, 20 Aug 2025 00:11:39 +0000
Message-ID: <428568.c3203308416@nixpkgs.nixlore.dev>
In-Reply-To: <428568@nixpkgs.nixlore.dev>
References: <428568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428568#issuecomment-3203308416
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dotlambda I thought the idea was to get this onto 25.05 so that we can ditch pgvecto.rs in 25.11? [#428568 (comment)](https://github.com/NixOS/nixpkgs/pull/428568#discussion_r2277652007)

I guess you're right. Anyway, backporting this PR should wait until people have tested it more.

> How would we handle the breaking change otherwise?

If 25.11 never moves to an Immich version that doesn't support pgvecto.rs then people could always migrate from 25.05 to 25.11 and from there to unstable or (hopefully) 26.05.
But since Immich sometimes introduces breaking changes that require migrating to intermediate versions first (see e.g. https://github.com/immich-app/immich/releases/tag/v1.137.0) that would be risky.

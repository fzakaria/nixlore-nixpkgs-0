From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: init at 0-unstable-2025-01-06
Date: Sun, 14 Dec 2025 23:42:05 +0000
Message-ID: <428206.c3652387992@nixpkgs.nixlore.dev>
In-Reply-To: <428206@nixpkgs.nixlore.dev>
References: <428206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428206#issuecomment-3652387992
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We (the Graphite Core Team) consider this in a good state for inclusion. The desktop app has reached feature parity with and better performance than the web app, and is well tested on NixOS.

Note on licensing:
Graphite’s code is fully licensed under Apache-2.0. However, official builds include branding assets (logos and icons) that are redistributable only for builds produced from the official repository, similar to Firefox’s branding model. We are unsure how best to model this in meta.license.

Our suggestion would be to use Apache-2.0 with a clear note about the branding assets. We would like to avoid `unfreeRedistributable`, as that would incorrectly suggest that Graphite itself is non-FOSS. If this approach is not acceptable, we would appreciate guidance on the preferred way to represent this case in nixpkgs.

As an alternative, we could make the application fetch the icons on first launch, but this would noticeably degrade the user experience.

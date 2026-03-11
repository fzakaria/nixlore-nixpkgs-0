From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 12.3.0 -> 13.2.1
Date: Wed, 11 Mar 2026 04:31:25 +0000
Message-ID: <498697.c4036283002@nixpkgs.nixlore.dev>
In-Reply-To: <498697@nixpkgs.nixlore.dev>
References: <498697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498697#issuecomment-4036283002
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on this PR a new minor release, 13.1.0, was published. Builds were tested with both `withRaster` settings for harfbuzz and gtk3.

This notably introduced cairo as a dependency for a 'full' harfbuzz build. This also affected tests by making hb-raster a mandatory component for fuzzing tests of the vector and raster components. I have added a `withRaster` option for now that allows a user to disable the `raster` components (and cairo dependency).

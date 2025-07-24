From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval: fail on asserts when generating attrpaths
Date: Thu, 24 Jul 2025 19:35:39 +0000
Message-ID: <426629.c3114683210@nixpkgs.nixlore.dev>
In-Reply-To: <426629@nixpkgs.nixlore.dev>
References: <426629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426629#issuecomment-3114683210
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release checks, which previously failed, are good now: https://hydra.nixos.org/job/nixpkgs/trunk/unstable#tabs-constituents

The only two pending jobs (manual, metrics) I see there have passed before, so if they fail it's unrelated to us.

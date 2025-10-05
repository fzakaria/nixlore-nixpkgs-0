From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Sun, 05 Oct 2025 10:57:37 +0000
Message-ID: <444973.r3302333282@nixpkgs.nixlore.dev>
In-Reply-To: <444973@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#pullrequestreview-3302333282
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This branch needs a change in `ci/supportedBranches.js`.

It needs to be added to `typeConfig` similar to `staging-next`.

In `orderConfig` it probably makes sense to put this at 2, similar to `staging`.

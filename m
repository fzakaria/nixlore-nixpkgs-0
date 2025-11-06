From: "rprospero" <rprospero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sasview: 5.0.6 -> 6.1.1
Date: Thu, 06 Nov 2025 14:10:16 +0000
Message-ID: <449089.r3428351819@nixpkgs.nixlore.dev>
In-Reply-To: <449089@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089#pullrequestreview-3428351819
X-GitHub-Login: rprospero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This suggestion fixes the original issue I found with SasView not loading.  This change enables SasView to load and I successfully fit a data set.  However, models that require TinyCC (e.g. Sphere) don't work because SasView isn't finding the compiler.  I'll see continue looking to find the solution to that issue.

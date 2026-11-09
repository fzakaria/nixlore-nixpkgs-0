From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve chicken and egg cross compilation
Date: Mon, 09 Nov 2026 15:46:47 +0000
Message-ID: <571984.c6744361570@nixpkgs.nixlore.dev>
In-Reply-To: <571984@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984#issuecomment-6744361570
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With ~930 rebuilds this sits between the 500 and 1000 thresholds; since they're all eggs, master seems fine to me, but a committer may prefer staging.

I prefer master for these because we can easily nixpkgs-review, and most of these are leaf packages that are batch imported and unused in nixpkgs.

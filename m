From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 01:46:25 +0000
Message-ID: <444470.c3316489554@nixpkgs.nixlore.dev>
In-Reply-To: <444470@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#issuecomment-3316489554
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais f7cb759accc7b0d6b51369640e2d5f7e789ae28d is my current approach to the zero-rebuild thing.  What we'd do is just revert that one commit on staging.

Alternately I could squash all the changes and then make another branch with the revert.

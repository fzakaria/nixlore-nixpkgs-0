From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-tuwunel: fix gcc & rustc leaking into closure
Date: Wed, 19 Nov 2025 13:38:16 +0000
Message-ID: <462394.c3552762001@nixpkgs.nixlore.dev>
In-Reply-To: <462394@nixpkgs.nixlore.dev>
References: <462394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462394#issuecomment-3552762001
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's do the rustc patch in #462712 since it's small enough.  If it turns out to be hard to maintain across version bumps, we'll switch back to the approach in this PR.

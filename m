From: "chordtoll" <chordtoll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.yarl: bump hash in response to minor upstream changes
Date: Thu, 02 Apr 2026 00:43:12 +0000
Message-ID: <498115.c4173819267@nixpkgs.nixlore.dev>
In-Reply-To: <498115@nixpkgs.nixlore.dev>
References: <498115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498115#issuecomment-4173819267
X-GitHub-Login: chordtoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, first time I cut this PR, it appeared to cause 6000+ rebuilds. Looks like that's sorted itself out since then. I've been a bit unclear on when changing the input derivation matters, and when only the hash of the output matters.

Pointed back to master, and confirmed with 0 rebuilds!

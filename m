From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fex: fix build with CMake 4.5
Date: Tue, 24 Nov 2026 07:46:17 +0000
Message-ID: <592455.c7125352920@nixpkgs.nixlore.dev>
In-Reply-To: <592455@nixpkgs.nixlore.dev>
References: <592455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592455#issuecomment-7125352920
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it is failing on gha runners during flaky timed tests, I got that same failure on the nixpkgs-review-gha run for the fex bump #586798 before CMake 4.5.

Edit: I tried skipping the flaky tests and it worked, but gha runners do not have enough space to complete the build. Running nixpkgs-review locally now.

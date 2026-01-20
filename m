From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uhd: fix Darwin build (fixes also Gnuradio build)
Date: Tue, 20 Jan 2026 21:58:23 +0000
Message-ID: <481933.c3775141671@nixpkgs.nixlore.dev>
In-Reply-To: <481933@nixpkgs.nixlore.dev>
References: <481933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481933#issuecomment-3775141671
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just managed to fix `uhd` on Darwin thanks to @fmeef's [PR](https://github.com/NixOS/nixpkgs/pull/457704), so the PR is now updated to include uhd normally. `gr-uhd` related changes are still applied in case we'll need them in the future.

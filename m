From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: can't open "New score" window
Date: Sat, 11 Jul 2026 18:11:34 +0000
Message-ID: <540783.c4948232369@nixpkgs.nixlore.dev>
In-Reply-To: <540783@nixpkgs.nixlore.dev>
References: <540783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540783#issuecomment-4948232369
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to reproduce the issue, and noticed also the `ASSERT FAILED` in the log - both on d407951447dcd00442e97087bf374aad70c04cea (from your system metadata) and on https://github.com/NixOS/nixpkgs/commit/62177c3b5d91203fc6dc8d00e2ed066c393f2bf1 (see https://github.com/NixOS/nixpkgs/pull/540304 ). I think this is an upstream issue - could you search there and if this is not reported open an issue there? Also, note that if you open a previous score, from there it _is_ possible to open a new score.

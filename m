From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticket: init at 0.3.2
Date: Mon, 16 Feb 2026 21:50:43 +0000
Message-ID: <487500.r3810606553@nixpkgs.nixlore.dev>
In-Reply-To: <487500@nixpkgs.nixlore.dev>
References: <487500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487500#pullrequestreview-3810606553
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Coming here from your blog.

All is good except a couple nitpicks. Supplying a function to `mkDerivation` is preferred. See `doc/stdenv/stdenv.chapter.md` for details.

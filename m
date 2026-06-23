From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ponyc: pony-lsp crashes with SIGILL
Date: Tue, 23 Jun 2026 15:52:00 +0000
Message-ID: <534591.c4780975259@nixpkgs.nixlore.dev>
In-Reply-To: <534591@nixpkgs.nixlore.dev>
References: <534591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534591#issuecomment-4780975259
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is the arch / linkarch in the build.  This should be a fairly simple patch.  I'll have a working draft of a PR this afternoon after work.

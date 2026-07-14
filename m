From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: remove rlwrap
Date: Tue, 14 Jul 2026 11:03:01 +0000
Message-ID: <538144.c4968441827@nixpkgs.nixlore.dev>
In-Reply-To: <538144@nixpkgs.nixlore.dev>
References: <538144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538144#issuecomment-4968441827
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds That's probably because `rlwrap` was already false by default. Also, while the diff makes it look like `installPhase` changed, it should be exactly the same. The noise is just from removing the `let` block and nixfmt auto-formatting the indentation.

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyaes: raise on default IV
Date: Thu, 26 Feb 2026 16:20:36 +0000
Message-ID: <491877.c3967670576@nixpkgs.nixlore.dev>
In-Reply-To: <491877@nixpkgs.nixlore.dev>
References: <491877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491877#issuecomment-3967670576
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I meant if the consumer always passes a random IV they are fine, and we don't need to mark the package vulnerable and break them from being cached. These are nixpkgs semantics.

Of course raising is the correct way, I just hadn't gotten back to this yet. Writing that comment was the moment I took a course correction.

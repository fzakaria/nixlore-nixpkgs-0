From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebview: 5.4 -> 6.0
Date: Tue, 26 Aug 2025 22:34:25 +0000
Message-ID: <436212.c3225939654@nixpkgs.nixlore.dev>
In-Reply-To: <436212@nixpkgs.nixlore.dev>
References: <436212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436212#issuecomment-3225939654
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I was wondering why this do not fail anymore all in sudden. 

The tests are now excluded from the wheel build, which is fine, see https://github.com/r0x0r/pywebview/commit/18dff2df9c35db144ae9531baeb9236882d7c034

However, it means we can drop the `checkPhase`, it's now pointless.

We can merge this once this is done.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: 10.3.0 -> 11.1.0
Date: Tue, 03 Mar 2026 23:09:31 +0000
Message-ID: <495669.c3994133999@nixpkgs.nixlore.dev>
In-Reply-To: <495669@nixpkgs.nixlore.dev>
References: <495669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495669#issuecomment-3994133999
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so I removed these `octavePackages.` update commits. I can confirm `octave` builds on all 4 platforms, and that many (nixpkgs-review hasn't finished) of the `octavePackages.`, even without the updates at #495985 are building. Also the `octave.passthru.tests.wrapper` builds fine.

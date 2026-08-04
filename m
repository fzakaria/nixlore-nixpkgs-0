From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: 1.98.10 -> 1.102.1
Date: Tue, 04 Aug 2026 00:00:40 +0000
Message-ID: <548465.c5173013037@nixpkgs.nixlore.dev>
In-Reply-To: <548465@nixpkgs.nixlore.dev>
References: <548465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548465#issuecomment-5173013037
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a commit fixing the `passthru.tests` failure.

Upstream added `TestRaceAttributedToPassingTest` and `TestRaceSuppressesFlakyRetry` in `cmd/testwrapper`, which invoke `go test -race`. Skip em.

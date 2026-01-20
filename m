From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sanic: disable failing test on darwin
Date: Tue, 20 Jan 2026 21:49:25 +0000
Message-ID: <479175.c3775107313@nixpkgs.nixlore.dev>
In-Reply-To: <479175@nixpkgs.nixlore.dev>
References: <479175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479175#issuecomment-3775107313
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sanic-ext bump needs msgspec 0.20.0. There's an open PR for msgspec 0.20.0 (#470239).

Update: msgspec bump is in `python-updates` now (https://github.com/NixOS/nixpkgs/pull/482364).

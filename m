From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winboat: unpin buildGo125Module
Date: Tue, 01 Sep 2026 16:55:03 +0000
Message-ID: <507647.r5080761880@nixpkgs.nixlore.dev>
In-Reply-To: <507647@nixpkgs.nixlore.dev>
References: <507647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507647#pullrequestreview-5080761880
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems fine. builds on x86_64-linux. i'll defer runtime testing to @Rexcrazy804 as i'm very much unfamiliar with this package and don't really have a use case for it.

i do wonder if we should be disabling cgo in the `go` derivation itself when building for mingw? there's nothing particularly winboat-specific here other than just building for mingw, so it seems to me like this is a "bug" in the go derivation. but this is probably fine as a temporary solution.

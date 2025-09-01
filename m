From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: Build with go 1.25
Date: Mon, 01 Sep 2025 15:55:15 +0000
Message-ID: <433687.c3242809762@nixpkgs.nixlore.dev>
In-Reply-To: <433687@nixpkgs.nixlore.dev>
References: <433687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433687#issuecomment-3242809762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So there is no real reason not to use the latest Go version to compile golangci, but not using the latest version does break linting in 1.25 based projects.

The internals of the compiler sometimes change and that is not covered by that stability guarantee and golangci-lint pokes into some of them.

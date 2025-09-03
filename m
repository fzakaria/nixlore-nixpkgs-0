From: "Luukvdm" <Luukvdm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: Build with go 1.25
Date: Wed, 03 Sep 2025 08:24:35 +0000
Message-ID: <433687.c3248202341@nixpkgs.nixlore.dev>
In-Reply-To: <433687@nixpkgs.nixlore.dev>
References: <433687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433687#issuecomment-3248202341
X-GitHub-Login: Luukvdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So there is no real reason not to use the latest Go version to compile golangci, but not using the latest version does break linting in 1.25 based projects.
> 
> The internals of the compiler sometimes change and that is not covered by that stability guarantee and golangci-lint pokes into some of them.

Your right :sweat_smile:, I compiled Golangci with 1.25, and that works fine. But when I run the testcases they come up with failures.

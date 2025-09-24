From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: go-swagger
Date: Wed, 24 Sep 2025 16:54:41 +0000
Message-ID: <445800.c3329860393@nixpkgs.nixlore.dev>
In-Reply-To: <445800@nixpkgs.nixlore.dev>
References: <445800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445800#issuecomment-3329860393
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember seeing this with one of my own applications. I think it is related to that golang.org/x/tools dependency that has an incompatibility with Go 1.25.

Upstream has a PR for this already: https://github.com/go-swagger/go-swagger/pull/3228

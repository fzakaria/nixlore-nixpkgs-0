From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The nixpkgs Go package has runtime components compiled with go1.25.0 but allows toolchain to be different versions and Version mismatches are treated as fatal errors instead of warnings.
Date: Wed, 22 Oct 2025 15:10:34 +0000
Message-ID: <454558.c3432915864@nixpkgs.nixlore.dev>
In-Reply-To: <454558@nixpkgs.nixlore.dev>
References: <454558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454558#issuecomment-3432915864
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not a macOS issue - it's a nixpkgs bug that needs to be fixed for the entire community!

Have you replicated it on NixOS or other linux distros?

This is a `GOROOT` mismatch which should not occur on NixOS.

https://stackoverflow.com/questions/46693653/compile-version-go1-9-does-not-match-go-tool-version-go1-9-1

Please run `go env` and check your own environment vars with `env`

Also please actually complete the issue form, youve not provided a nixpkgs version/commit

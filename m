From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Wed, 30 Jul 2025 23:29:59 +0000
Message-ID: <428733.c3138103473@nixpkgs.nixlore.dev>
In-Reply-To: <428733@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#issuecomment-3138103473
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, failure is caused by rate limitation, this has nothing to do with your changes:
```
Error: Unhandled error: HttpError: API rate limit exceeded for installation. If you reach out to GitHub Support for help, please include the request ID 1C01:1F61A:B10827:1663625:688AAA77 and timestamp 2025-07-30 23:27:51 UTC.
```

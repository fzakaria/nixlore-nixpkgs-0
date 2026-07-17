From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wordfreq: 3.0.2 -> 3.2.0
Date: Fri, 17 Jul 2026 07:29:08 +0000
Message-ID: <542527.c5000161661@nixpkgs.nixlore.dev>
In-Reply-To: <542527@nixpkgs.nixlore.dev>
References: <542527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542527#issuecomment-5000161661
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `v3.2` tag is not published on PyPI or as a GitHub release, and the tagged source still declares version `3.1.1`. It also adds a runtime dependency on `locate`, which is not packaged in nixpkgs. A bump would therefore require packaging that dependency and resolving the version mismatch, so I chose the narrower backport. I can rework it if you would still prefer tracking the tag.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)

From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.posthog: 7.71.0 -> 7.91.1
Date: Sat, 31 Oct 2026 20:40:59 +0000
Message-ID: <578265.r5724814474@nixpkgs.nixlore.dev>
In-Reply-To: <578265@nixpkgs.nixlore.dev>
References: <578265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578265#pullrequestreview-5724814474
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > only one test hits the mcp 2 field rename
>
> Can you link to an upstream issue for that?

PostHog/posthog-python#1166

The test failure isn't a runtime issue with the mcp 2 field rename. The test is just malformed, and it was never caught upstream because it only surfaces when the test dep `fastmcp` 4 is missing (which is the case in nixpkgs).

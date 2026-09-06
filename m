From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgx: enable strictDeps, enable structuredAttrs
Date: Sun, 06 Sep 2026 16:59:10 +0000
Message-ID: <552762.c5560750014@nixpkgs.nixlore.dev>
In-Reply-To: <552762@nixpkgs.nixlore.dev>
References: <552762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552762#issuecomment-5560750014
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ethancedwards8 You seem to be more familiar with the Go ecosystem than I am - do you know how to use this fetcher? Maybe I / we could add a test before I do a blind merge.

yeah so it looks like this is mostly unused/deprecated. upstream `gx` and `gx-go` haven't been updated in 7 years, and I'm having a hard time finding projects that still even use gx. There are no consumers within Nixpkgs and I kinda doubt there are any downstream. We'd need to add a release note if we remove, though.

I'm in favor of keeping, I think, but I'm curious what you think. In the meantime I'll open a PR to create a few tests.

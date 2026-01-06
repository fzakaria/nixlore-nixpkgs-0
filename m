From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: folly
Date: Tue, 06 Jan 2026 01:03:32 +0000
Message-ID: <474194.c3712666099@nixpkgs.nixlore.dev>
In-Reply-To: <474194@nixpkgs.nixlore.dev>
References: <474194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474194#issuecomment-3712666099
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> march mtune zen4 build

This is not a supported configuration and we don’t have the maintenance resources to keep it working, nor the CI builds to validate it. Please work to diagnose the root cause of issues you run into and work with upstreams to get them fixed. We may merge targeted fixes in our downstream packages, but nothing invasive. See https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md for rough expectations; I would say this configuration is comparable to tier 4.

> Tests failing, just disable them.

No, these packages are a huge pain to maintain and have a lot of flaky issues upstream. We already have to disable enough tests without trying to cover a combinatorial explosion of non‐standard configurations.

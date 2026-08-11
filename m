From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchCargoVendor: make crates.io URL configurable
Date: Tue, 11 Aug 2026 20:00:18 +0000
Message-ID: <537057.c5258183337@nixpkgs.nixlore.dev>
In-Reply-To: <537057@nixpkgs.nixlore.dev>
References: <537057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537057#issuecomment-5258183337
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt Thanks for the detailed explanation! I've created a new PR based on your suggestions: https://github.com/NixOS/nixpkgs/pull/551591,  built on top of your PR. It's currently marked as a draft since we'll need to get your PR merged first.  I'm not sure about the best GitHub workflow for stacked PRs, so let me know if you prefer a different approach.

Does this new PR look good to you, or do you still see any issues?

I also added an explanation of the possible use cases to the docs:

> It is useful for routing crate downloads through an internal mirror (e.g., an Artifactory or Nexus proxy) in environments where builds cannot reach crates.io directly, and for pinning downloads to a mirror you control so that upstream outages or changes do not break builds.

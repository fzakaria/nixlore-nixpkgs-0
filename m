From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-spice: format
Date: Fri, 25 Jul 2025 18:31:04 +0000
Message-ID: <428350.c3119922479@nixpkgs.nixlore.dev>
In-Reply-To: <428350@nixpkgs.nixlore.dev>
References: <428350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428350#issuecomment-3119922479
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really. This PR came up on Matrix. The issue is that successful formatting checks still allow merges into the branch even after the formatting check has switched to use the new version, so you can merge “green” PRs that break the branch. A merge queue would fix that.

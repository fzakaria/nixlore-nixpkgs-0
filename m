From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: introduce option to use `nom`
Date: Tue, 28 Jul 2026 18:05:15 +0000
Message-ID: <546382.c5107899898@nixpkgs.nixlore.dev>
In-Reply-To: <546382@nixpkgs.nixlore.dev>
References: <546382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546382#issuecomment-5107899898
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought they were motivated by the change, but I'll break them into a separate, precursor PR.

- https://github.com/NixOS/nixpkgs/pull/546769

For what it's worth, @thiagokokada, I think the insistence on separate PRs (instead of separate commits) adds unnecessary toil. I'm doing it, but I think your standard here is idiosyncratic and doesn't add value. The need to refactor here is motivated by the PR's changes. By my lights, it belongs in the PR.

Separate commits, absolutely.

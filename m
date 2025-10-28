From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Reverted] First-class GitHub team reviews
Date: Tue, 28 Oct 2025 07:40:46 +0000
Message-ID: <456341.c3455015610@nixpkgs.nixlore.dev>
In-Reply-To: <456341@nixpkgs.nixlore.dev>
References: <456341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456341#issuecomment-3455015610
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this merge was way too quick. We didn't go through a round of review on this. This introduces new Bash code against our [policy](https://github.com/NixOS/nixpkgs/blob/master/ci/README.md#github-specific-code). Revert in #456391, @infinisil please open it again, so that we can properly discuss it.

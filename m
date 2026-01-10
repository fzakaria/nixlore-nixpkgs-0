From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add SLSA Go releaser workflow
Date: Sat, 10 Jan 2026 11:15:10 +0000
Message-ID: <478702.rc2678567424@nixpkgs.nixlore.dev>
In-Reply-To: <478702.patch.204450b2bfbb@nixpkgs.nixlore.dev>
References: <478702@nixpkgs.nixlore.dev> <478702.patch.204450b2bfbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478702#discussion_r2678567424
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/go-ossf-slsa3-publish.yml b/.github/workflows/go-ossf-slsa3-publish.yml
> @@ -0,0 +1,38 @@
> [...]
> +  release:
> +    types: [created]
> +
> +permissions: read-all
> +
> +jobs:
> +  # ========================================================================================================================================
> +  #     Prerequesite: Create a .slsa-goreleaser.yml in the root directory of your project.

Spelling error: "Prerequesite" should be "Prerequisite".
```suggestion
  #     Prerequisite: Create a .slsa-goreleaser.yml in the root directory of your project.
```

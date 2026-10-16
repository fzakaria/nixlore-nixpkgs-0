From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchCargoVendor: make crates URL configurable
Date: Fri, 16 Oct 2026 18:10:12 +0000
Message-ID: <551591.c6221792766@nixpkgs.nixlore.dev>
In-Reply-To: <551591@nixpkgs.nixlore.dev>
References: <551591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551591#issuecomment-6221792766
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have cherry picked the changes from the PR merged into staging, but did not rebase on top of staging to avoid having to rebuild too many things.

Proper rebase needed before merging.

Also, I have modified the original commit to not make everything optional: now there's always an overrides file given to the fetcher, simplifying the logic a lot.

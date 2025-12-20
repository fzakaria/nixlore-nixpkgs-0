From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: fix overriding pnpm version for backwards compatibility
Date: Sat, 20 Dec 2025 11:05:31 +0000
Message-ID: <472669.r3601054830@nixpkgs.nixlore.dev>
In-Reply-To: <472669@nixpkgs.nixlore.dev>
References: <472669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472669#pullrequestreview-3601054830
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I also tested it with the package from the linked issue where this bug was found. I checked out https://github.com/Jovian-Experiments/Jovian-NixOS/commit/c7f6f8e02074c057ed3f47f72faf56e38bbbc8cf, used this branch and `decky-loader` and its `pnpmDeps` rebuild fine.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>

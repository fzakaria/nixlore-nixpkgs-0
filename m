From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.05] fetchPnpmDeps: pin SQLite to 3.51.2 to fix hashes broken by the SQLite bump
Date: Sat, 07 Nov 2026 13:24:51 +0000
Message-ID: <580769.c6707515335@nixpkgs.nixlore.dev>
In-Reply-To: <580769@nixpkgs.nixlore.dev>
References: <580769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580769#issuecomment-6707515335
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-darwin` (sandbox = relaxed)
> :x: 7 packages failed to build:

>
- tests.pnpm.pnpm-workspaces.legacy
>
- tests.pnpm.pnpm-workspaces.structured
>
- tests.pnpm.pnpm_11_v3
>
- tests.pnpm.pnpm_11_v4
>
- tests.pnpm.pnpm_12_v4
>
- tests.pnpm.pnpm_12_v5
>
- tests.pnpm.pnpm_12_v5_gvs
> :white_check_mark: 1 package built:

>
- tests.pnpm.pnpm-fixup-state-db
>

This is a due to a pre-existing nodejs build failure.

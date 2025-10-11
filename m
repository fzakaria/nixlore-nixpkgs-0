From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Sat, 11 Oct 2025 12:24:49 +0000
Message-ID: <450864.rc2422775024@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2422679485@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2422679485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2422775024
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/get-teams.sh b/ci/get-teams.sh

I'm not enthusiastic about that, and I don't see a policy against the introduction of bash scripts. In line with our [policy against style-based reviews](https://github.com/NixOS/nixpkgs/blob/fe584505f5ca13f40ff73f6617b3c1349b2d10eb/CONTRIBUTING.md?plain=1#L686-L690), leaving this as bash should be fine.

From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.{various}: convert all sha256 to hash in fetchFromGitHub
Date: Wed, 14 Oct 2026 13:57:36 +0000
Message-ID: <573526.r5519097968@nixpkgs.nixlore.dev>
In-Reply-To: <573526@nixpkgs.nixlore.dev>
References: <573526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573526#pullrequestreview-5519097968
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- no rebuilds (= nix accepts these hashes as identical)
- only hashes were changed
- i was skeptical with 205+/- yet only 204 files changed, but one file had two fetchers with `sha256 = ...;`

I think this is good to go.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>

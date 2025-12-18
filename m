From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchurl: builder.sh: handle `urls` as a Bash array
Date: Thu, 18 Dec 2025 12:01:26 +0000
Message-ID: <471851.r3592371112@nixpkgs.nixlore.dev>
In-Reply-To: <471851@nixpkgs.nixlore.dev>
References: <471851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471851#pullrequestreview-3592371112
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. The test failures seem to be darwin-specific network issues? I wonder if `sandbox = off` would resolve them?

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>

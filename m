From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cspell: 9.7.0 -> 10.4.0
Date: Thu, 05 Nov 2026 13:09:17 +0000
Message-ID: <581522.r5785419524@nixpkgs.nixlore.dev>
In-Reply-To: <581522@nixpkgs.nixlore.dev>
References: <581522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581522#pullrequestreview-5785419524
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Checked that:
- It builds
- Diff looks reasonable
- Even if we have a major version change as was already explained it is not a breaking change since we do not have nodejs 20 https://github.com/streetsidesoftware/cspell/releases/tag/v10.0.0
- Tested basic functionality: Works.

In general the diff looks good to me.

To only think that is not clear to me is if "needed to build the cspell-types" is part of the update or is a separate logical step.

Reviewed-by: mBornand <mBornand@users.noreply.github.com>

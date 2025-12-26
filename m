From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] versionCheckHook: use current coreutils env
Date: Fri, 26 Dec 2025 22:01:39 +0000
Message-ID: <474203.c3693410558@nixpkgs.nixlore.dev>
In-Reply-To: <474203@nixpkgs.nixlore.dev>
References: <474203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474203#issuecomment-3693410558
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the root cause is that the bootstrap tools use coreutils 9.4, and --argv0 was added in coreutils 9.5 (https://github.com/coreutils/coreutils/commit/193449b17334649a2abcbca589544d858fca92a1). Maybe the better solution is to update the bootstrap tarballs, in that case?

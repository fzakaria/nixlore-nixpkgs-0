From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk: 21.0.7+6 -> jdk-21.0.8+9
Date: Mon, 18 Aug 2025 23:21:20 +0000
Message-ID: <432442.c3198700862@nixpkgs.nixlore.dev>
In-Reply-To: <432442@nixpkgs.nixlore.dev>
References: <432442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432442#issuecomment-3198700862
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jdk-21.0.8-ga doesn't parse with an error about how `'a' is not a valid numerical value for VERSION_BUILD` (presumably from `-ga`) failing at the configure step similar to this error https://github.com/adoptium/temurin-build/issues/3911

Bumped version to `jdk-21.0.8+9` for retest

**EDIT**: this tag worked (it's the same commit as the -ga tag also)

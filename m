From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] llvmPackages.*: enable strict Deps, enable structuredAttrs
Date: Wed, 16 Sep 2026 10:37:23 +0000
Message-ID: <553112.c5696109322@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112#issuecomment-5696109322
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SFrijters thanks for tagging the probable fix. I'll take a look.

Side note: Looks like the fix doesn't include a regression test case. Not that the code around it has coverage, but we really should start adding more runtime checks for what we ship. Otherwise it's whack-a-mole.

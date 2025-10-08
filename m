From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 3.2.5 -> 3.2.6
Date: Wed, 08 Oct 2025 06:04:31 +0000
Message-ID: <448677.c3379754448@nixpkgs.nixlore.dev>
In-Reply-To: <448677@nixpkgs.nixlore.dev>
References: <448677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448677#issuecomment-3379754448
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in #449347.

> On this topic (out of curiosity); Can anyone explain how this merge got through while the build is at this point in time failing?
> Since this is a build failure I expected the r-ryantm bot to fail during update. The build checks on this PR also didn't fail.

The bot tested the change on a commit that did not include the CVE fix.

From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qelectrotech: fix build and resource paths
Date: Fri, 03 Jul 2026 18:30:14 +0000
Message-ID: <533961.c4878621690@nixpkgs.nixlore.dev>
In-Reply-To: <533961@nixpkgs.nixlore.dev>
References: <533961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533961#issuecomment-4878621690
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then please do it :) Let's wait also a day or two for their response.

Thanks. I agree that the Qt-only widget patch is a good candidate for upstreaming, and I can try to do that separately when I have time. However, I do not want to make this PR depend on that follow-up work.

I do not personally use qelectrotech; my motivation here is to restore a working package for nixpkgs users. The package currently does not build on `master`, and another user has already confirmed that this PR fixes the package, including language switching.

Since the resource path, wrapper and installPhase changes are nixpkgs-specific packaging fixes anyway, I do not think this nixpkgs fix should be blocked on waiting for an upstream response.

If upstreaming first is considered a hard requirement for merging this, that is fine too. In that case I would rather leave this for someone who needs qelectrotech or has the time to drive the upstream side as well. I might have time to look into it next week at the earliest.

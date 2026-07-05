From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qelectrotech: fix build and resource paths
Date: Sun, 05 Jul 2026 08:59:16 +0000
Message-ID: <533961.c4885464218@nixpkgs.nixlore.dev>
In-Reply-To: <533961@nixpkgs.nixlore.dev>
References: <533961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533961#issuecomment-4885464218
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Then please do it :) Let's wait also a day or two for their response.
> 
> Thanks. I agree that the Qt-only widget patch is a good candidate for upstreaming, and I can try to do that separately when I have time. However, I do not want to make this PR depend on that follow-up work.
> 
> I do not personally use qelectrotech; my motivation here is to restore a working package for nixpkgs users. The package currently does not build on `master`, and another user has already confirmed that this PR fixes the package, including language switching.

That's nice of you to put this effort for them, so maybe the package maintainer would like to send that patch upstream (it shouldn't be that hard...).

Also it'd be nice to fix the distinct issues in separate commits here in Nixpkgs if possible.

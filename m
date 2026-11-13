From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresql_14: remove
Date: Fri, 13 Nov 2026 07:33:00 +0000
Message-ID: <586683.c6847009570@nixpkgs.nixlore.dev>
In-Reply-To: <586683@nixpkgs.nixlore.dev>
References: <586683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586683#issuecomment-6847009570
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I guess it's fine that it's breaking here now: https://hydra.nixos.org/build/353103041/step/1/log/tail

That's unfortunate, but judging by the error message, this should be buildable by setting `gssSupport = false`. I don't even have an x86_64-darwin builder set up anymore to test, though. I don't think we would spend any more effort on diagnosing / fixing this, given the combination of EOL PostgreSQL and EOL system.

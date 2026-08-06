From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Thu, 06 Aug 2026 20:40:59 +0000
Message-ID: <471079.c5208983548@nixpkgs.nixlore.dev>
In-Reply-To: <471079@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#issuecomment-5208983548
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sorry about the redundant PR, I somehow missed yours at the time.

At this point, I don't think we should blindly copy patterns from the R wrapper. Like I said, the existing R/rWrapper distinction is sort of confusing and I wouldn't want to double down on it without understanding why. Maybe we could ping some of the R maintainers about it.

> still I couldn't figure out how to config your packaged version of Arc together with installed R packages and Zed

The snippet I gave above shows how to add R packages, does that help? I don't use Zed but if you can provide some more details about how you're trying to set it up, I can take a look.

From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: add updateScript and do some housekeeping
Date: Wed, 22 Jul 2026 20:25:52 +0000
Message-ID: <544593.c5051114174@nixpkgs.nixlore.dev>
In-Reply-To: <544593@nixpkgs.nixlore.dev>
References: <544593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544593#issuecomment-5051114174
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems generally good to me, I'll look more closely + test when I have a bit more time.

Preliminary nit: `appMap` seems like it would be better to put in `passthru` than leaving in the toplevel package attributes.

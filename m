From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-unwrapped: wrong GTK theme/font used after updating from 74cc63f to 8f0500b
Date: Fri, 24 Jul 2026 11:59:09 +0000
Message-ID: <540847.c5069600528@nixpkgs.nixlore.dev>
In-Reply-To: <540847@nixpkgs.nixlore.dev>
References: <540847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540847#issuecomment-5069600528
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then it could be the same fontconfig issue affecting chromium.

https://github.com/NixOS/nixpkgs/issues/541553
https://github.com/NixOS/nixpkgs/pull/540695

https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/9fc06d7048800498e30e168154e7ba7fcc8cc376
https://bugzilla.mozilla.org/show_bug.cgi?id=2051021

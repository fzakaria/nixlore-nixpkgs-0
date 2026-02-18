From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for zlib
Date: Wed, 18 Feb 2026 08:57:36 +0000
Message-ID: <490999.c3919522663@nixpkgs.nixlore.dev>
In-Reply-To: <490999@nixpkgs.nixlore.dev>
References: <490999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490999#issuecomment-3919522663
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have tried building it with cmake but the tests fail and pkg-config files are incorrectly generated so it will need more work if we want to switch.

Maybe we can update to 1.3.2 and keep using the `configure && make` build in the meantime, especially if there are security fixes there.

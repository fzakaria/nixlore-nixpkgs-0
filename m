From: "dinckelman" <dinckelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-bin: Malformed signature in the wrapper causes a SIGKILL instantly
Date: Sun, 08 Nov 2026 10:09:03 +0000
Message-ID: <583738.c6720184100@nixpkgs.nixlore.dev>
In-Reply-To: <583738@nixpkgs.nixlore.dev>
References: <583738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583738#issuecomment-6720184100
X-GitHub-Login: dinckelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe related: [#457408](https://github.com/NixOS/nixpkgs/pull/457408)

It could be, however this issue was introduced with firefox 159.x, at least on my end. I could not reproduce this with 158.x or lower with an identical config.

In the meantime, I've removed both my profiles and the package itself, did a clean gc, then reinstalled both from scratch. No changes there. I can still get any unwrapped package to open, or any <=158.x wrapped one to open as well

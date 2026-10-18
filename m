From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ns-usbloader: add darwin support
Date: Sun, 18 Oct 2026 21:24:10 +0000
Message-ID: <575440.c6255322630@nixpkgs.nixlore.dev>
In-Reply-To: <575440@nixpkgs.nixlore.dev>
References: <575440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575440#issuecomment-6255322630
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force-pushed a change only to clean up the platforms:
`platforms = lib.platforms.linux ++ lib.platforms.darwin;`

From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia driver: unable to resume from suspend
Date: Mon, 06 Jul 2026 20:28:13 +0000
Message-ID: <539036.c4897322179@nixpkgs.nixlore.dev>
In-Reply-To: <539036@nixpkgs.nixlore.dev>
References: <539036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539036#issuecomment-4897322179
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiskae you mean

> Fixed a bug that could cause suspend and resume to fail on systems with runtime D3 (RTD3) power management enabled.

?

Does that refer to:

`powerManagement.enable = false;`

?

I had that issue before, so i disabled it: https://github.com/NixOS/nixpkgs/issues/476690#issuecomment-3764453096

I can confirm that it works now with 595.84.

From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Mon, 28 Jul 2025 15:33:47 +0000
Message-ID: <428733.c3127792973@nixpkgs.nixlore.dev>
In-Reply-To: <428733@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#issuecomment-3127792973
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not too keen on having such an unusual layout. I would recommend you to take the same approach as for the other python modules. Of course, this is a subjective opinion, so feel free to ignore it.

No, I get it. I remember seeing it in another Python module though, but it doesn't seem to be that popular of a style indeed.
Reverted to the previous way with the `rec` attribute set.

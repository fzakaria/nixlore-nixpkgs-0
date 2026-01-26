From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coloraide: 6.2 -> 7.0
Date: Mon, 26 Jan 2026 08:44:14 +0000
Message-ID: <478631.c3798464354@nixpkgs.nixlore.dev>
In-Reply-To: <478631@nixpkgs.nixlore.dev>
References: <478631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478631#issuecomment-3798464354
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes this is a known upstream issue:

- https://github.com/beetbox/beets/issues/6232

IIRC this hydra failure has bothered people before, so here's a fix:

- https://github.com/NixOS/nixpkgs/pull/483907

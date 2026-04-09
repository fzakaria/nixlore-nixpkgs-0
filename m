From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.black: 25.1.0 -> 26.3.1
Date: Thu, 09 Apr 2026 16:41:43 +0000
Message-ID: <508073.c4215907302@nixpkgs.nixlore.dev>
In-Reply-To: <508073@nixpkgs.nixlore.dev>
References: <508073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508073#issuecomment-4215907302
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is quite some trickle down effect here. The new version resulted in a pytokens update, which in turn resulted in a mypy update which now requires a librt update.

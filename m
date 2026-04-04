From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 9.5.0 -> 9.6.0
Date: Sat, 04 Apr 2026 07:22:41 +0000
Message-ID: <505019.c4186662015@nixpkgs.nixlore.dev>
In-Reply-To: <505019@nixpkgs.nixlore.dev>
References: <505019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505019#issuecomment-4186662015
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume you'd better consider what to do with `release-25.11`, too?

#505938 manually applies the commits to fix the CVE issues. We aren't backporting the version bump because 9.0+ requires python 3.14 and I'm not confident in the stability of 3.14 in 25.11.

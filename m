From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xtool: init at 1.24.0
Date: Sun, 30 Aug 2026 03:52:42 +0000
Message-ID: <548520.c5466565602@nixpkgs.nixlore.dev>
In-Reply-To: <548520@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520#issuecomment-5466565602
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The intended consumer is [xtool](https://github.com/xtool-org/xtool), which links xadi on Linux to generate anisette data for Apple ID login. xtool needs the Swift 6.3 toolchain (#343210), so it can't be packaged yet.

I see they’re building with 6.3 in CI, but xtool’s `Package.swift` only lists 6.0 as the requirement. The Swift 6 update should be coming soon (see: https://github.com/NixOS/nixpkgs/pull/557896). It’s 6.2.4, but I will be adding 6.3 after it’s merged.

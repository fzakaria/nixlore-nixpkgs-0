From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_jellyfin-media-player_1.12.0_=E2=86=92_jell?= =?utf-8?q?yfin-desktop_2.0.0?=
Date: Mon, 15 Dec 2025 01:16:04 +0000
Message-ID: <470865.c3652519554@nixpkgs.nixlore.dev>
In-Reply-To: <470865@nixpkgs.nixlore.dev>
References: <470865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470865#issuecomment-3652519554
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems this is solved by https://github.com/NixOS/nixpkgs/pull/469223 - I started attempting this upgrade, but the linked PR uses the exact same commit as the tagged v2 release (which was minted after the PR was created 😄)

I'd hit issues when building locally on a partially completed patch around `mpvqt` that's described here a fair bit: https://github.com/NixOS/nixpkgs/pull/465340 curious to see if that issue persists on `darwin` with the initially linked PR

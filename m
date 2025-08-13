From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_parabolic:_2025.6.0_=E2=86=92_2025.8.1?=
Date: Wed, 13 Aug 2025 00:08:56 +0000
Message-ID: <430728.c3181643133@nixpkgs.nixlore.dev>
In-Reply-To: <430728@nixpkgs.nixlore.dev>
References: <430728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430728#issuecomment-3181643133
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I have confirmed that it works and runs from the binary, I was referring to https://github.com/NixOS/nixpkgs/issues/406983 where the desktop file would bypass the wrapper and thus the binaries needed at runtime wouldn't be present.

Since the `postPatch` phase still applies, I can only deduce that this issue still persists and we need it. I'm fine with doing desktop integration tests again if it's needed.

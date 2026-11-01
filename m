From: "cornservant" <cornservant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_tracy_0.13.1_=E2=86=92_0.14.1?=
Date: Sun, 01 Nov 2026 12:02:28 +0000
Message-ID: <556389.c6557660639@nixpkgs.nixlore.dev>
In-Reply-To: <556389@nixpkgs.nixlore.dev>
References: <556389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556389#issuecomment-6557660639
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this works for me™: https://github.com/cornservant/tracy-0.14-for-nixos-26.05

changes:
- updated tracy version + hash
- updated the dependencies+hashes according to tracy's `cmake/vendor.cmake`, added m4dc
- `extra/desktop/tracy.desktop` doesn't contain the hardcoded `/usr/bin/...` anymore, so I removed the substitution in the postInstall step. 
- maybe some more that I forgot

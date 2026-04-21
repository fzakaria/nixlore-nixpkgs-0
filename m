From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: Remove libsodium and libz transistive dependencies from bitcoin
Date: Tue, 21 Apr 2026 12:30:08 +0000
Message-ID: <474827.c4288528675@nixpkgs.nixlore.dev>
In-Reply-To: <474827@nixpkgs.nixlore.dev>
References: <474827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474827#issuecomment-4288528675
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the most expedient solution is to rollback only 57b26dec73a9f26c301322e4ceec0618a51994aa.  This will keep the zeromq libsodium fix and we can try again with sqlite's zlib in a follow up PR.

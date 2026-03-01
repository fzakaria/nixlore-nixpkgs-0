From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mprime: 30.19b21 -> 31.04b02, modernize, add doc
Date: Sun, 01 Mar 2026 23:35:53 +0000
Message-ID: <495350.c3981302659@nixpkgs.nixlore.dev>
In-Reply-To: <495350@nixpkgs.nixlore.dev>
References: <495350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495350#issuecomment-3981302659
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grepped the makefiles and the string to be replaced exists in both `linux/makefile` and `linux64/makefile`, but not in `macosx64/makefile`, so this should be the right `optionalString` condition?

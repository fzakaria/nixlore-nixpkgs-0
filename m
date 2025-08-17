From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vscode-extensions.ms-dotnettools.csdevkit:_swit?= =?utf-8?q?ch_to_libxml2=5F13_that_=E2=80=A6?=
Date: Sun, 17 Aug 2025 19:22:29 +0000
Message-ID: <434468.c3194600188@nixpkgs.nixlore.dev>
In-Reply-To: <434468@nixpkgs.nixlore.dev>
References: <434468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434468#issuecomment-3194600188
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I misunderstood the situation, in my head the ABI breakage meant that the new libxml is incompatible with the old one, but turns out for some packages it isn't the case, and can be symlinked. This is also the case for 2 other packages I opened this type of PR. Apologies for everyone about the ping

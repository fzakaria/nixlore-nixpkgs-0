From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umple: 1.37.0 -> 1.37.1, tweak update script
Date: Mon, 17 Aug 2026 23:51:56 +0000
Message-ID: <553747.c5321623276@nixpkgs.nixlore.dev>
In-Reply-To: <553747@nixpkgs.nixlore.dev>
References: <553747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553747#issuecomment-5321623276
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The umple-lsp failures are unrelated to these changes and are fixed in a new PR: #553753

As for aarch64-darwin, it seems to be a Gradle issue. I'll try running without sandbox, maybe?

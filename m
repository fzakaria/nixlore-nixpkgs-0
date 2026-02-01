From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: 0.20.5 -> 2.0.1
Date: Sun, 01 Feb 2026 00:46:33 +0000
Message-ID: <485765.c3829896929@nixpkgs.nixlore.dev>
In-Reply-To: <485765@nixpkgs.nixlore.dev>
References: <485765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485765#issuecomment-3829896929
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests `297 passed, 75 failed, 0 skipped`.
Many test fail because `bsdmainutils` is missing from `nativeCheckInputs`.
`bsdmainutils` is not currently on nixpkgs

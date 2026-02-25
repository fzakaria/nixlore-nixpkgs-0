From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: move NIX_CFLAGS_LINK vars into env for structuredAttrs
Date: Wed, 25 Feb 2026 14:39:14 +0000
Message-ID: <492176.c3959707927@nixpkgs.nixlore.dev>
In-Reply-To: <492176@nixpkgs.nixlore.dev>
References: <492176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492176#issuecomment-3959707927
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `report.md` logs attached to your test run unfortunately basically just say "1 failed test" without actual error message, and I don't have any Darwin equipment to test myself. I'd expect a problem with a linker flag to manifest earlier, during the actual build, but I can't be sure.

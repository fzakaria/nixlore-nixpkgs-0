From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] librist: 0.2.11 -> 0.2.20 and refactor
Date: Sat, 17 Oct 2026 18:29:59 +0000
Message-ID: <575279.c6238594578@nixpkgs.nixlore.dev>
In-Reply-To: <575279@nixpkgs.nixlore.dev>
References: <575279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575279#issuecomment-6238594578
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you're refactoring anyway, could you perhaps add `strictDeps = true;` and `__structuredAttrs = true;`? Otherwise I'll do it after this gets merged (trying to get those two set in most packages with a large number of rebuilds).

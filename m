From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond: enable structuredAttrs
Date: Thu, 27 Aug 2026 14:25:18 +0000
Message-ID: <557022.c5440561341@nixpkgs.nixlore.dev>
In-Reply-To: <557022@nixpkgs.nixlore.dev>
References: <557022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557022#issuecomment-5440561341
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not surprised, there's only like 3 packages that need lilypond anyway

It appears in `asciidoc`, [which itself caused many rebuilds](https://github.com/NixOS/nixpkgs/pull/551633), but I didn't check in what capacity. Probably a more minimal version is used for the low-level stuff, so this doesn't affect that.

From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/php: update composer parameters and variable expansion
Date: Sat, 26 Jul 2025 14:21:06 +0000
Message-ID: <428443.r3058216785@nixpkgs.nixlore.dev>
In-Reply-To: <428443@nixpkgs.nixlore.dev>
References: <428443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428443#pullrequestreview-3058216785
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It looks like there is a bool coercion issue with this new syntax. I think the expressions that check for certain arguments are resolving to 1 and some sort of nullish value.

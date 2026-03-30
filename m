From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: use installFonts hook
Date: Mon, 30 Mar 2026 08:33:21 +0000
Message-ID: <500040.r4028849305@nixpkgs.nixlore.dev>
In-Reply-To: <500040@nixpkgs.nixlore.dev>
References: <500040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500040#pullrequestreview-4028849305
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nice effort, bringing good code cleanup.
Some minor clarifications need to be done.

Regarding my comment  on missing $webfonts, would be nice to add check into installfont to explicit fail build, if `$webfonts output missed.

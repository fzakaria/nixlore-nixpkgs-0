From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: Fix the surprising behaviour of toSentenceCase
Date: Sun, 14 Jun 2026 11:43:33 +0000
Message-ID: <477214.c4701638348@nixpkgs.nixlore.dev>
In-Reply-To: <477214@nixpkgs.nixlore.dev>
References: <477214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477214#issuecomment-4701638348
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks backwards compat, so I don't think we should do this. Can be a separate function while we deprecate this one though.

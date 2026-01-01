From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python3Packages.langchain*: fixes and updates; python3Packages.groq: 0.37.1 -> 1.0.0
Date: Thu, 01 Jan 2026 00:46:33 +0000
Message-ID: <474189.c3703114510@nixpkgs.nixlore.dev>
In-Reply-To: <474189@nixpkgs.nixlore.dev>
References: <474189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474189#issuecomment-3703114510
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, queued up one last nix-review to run before I merge.

While we wait, some backport questions:
* I assume these are all inter-dependent, and therefore all need to be backported? Or could we get away with only backporting one/some?
* Outside of the 3 breaking changes mentioned in the security advisory, are there any other breaking changes between the versions 25.11 are on and the ones in this PR? Or would we have to backport only the security patches to whatever version 25.11 is on?

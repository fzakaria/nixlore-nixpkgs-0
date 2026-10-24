From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open62541: 1.4.22 -> 1.5.10, open62541pp: mark broken
Date: Sat, 24 Oct 2026 12:27:53 +0000
Message-ID: <561440.c6384206796@nixpkgs.nixlore.dev>
In-Reply-To: <561440@nixpkgs.nixlore.dev>
References: <561440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561440#issuecomment-6384206796
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream open62541pp has not yet been ported to open62541 1.5.x and would break (https://github.com/open62541pp/open62541pp/issues/695).
If this is acceptable, I'm happy to remove the versioned attr. Note that I had exactly that in #486432 which was open for 5 months and was not merged. I assumed it has to do with breaking open62541pp and so I made a versioned attr.

As for open62541 on aarch64-darwin, I think I will mark it as broken and it can be fixed after nixpkgs 26.11.

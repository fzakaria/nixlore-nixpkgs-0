From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.4.9 -> 2.5.19
Date: Thu, 21 Aug 2025 20:40:29 +0000
Message-ID: <435641.c3212010023@nixpkgs.nixlore.dev>
In-Reply-To: <435641@nixpkgs.nixlore.dev>
References: <435641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435641#issuecomment-3212010023
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

Moving branches from 2.4 to 2.5 is something we should consider carefully for compatibility with the rest of the PGP ecosystem, even with FreePG patches.

Afaik the main change in 2.5 is PQC which is not compatible with [draft-ietf-openpgp-pqc-12](https://datatracker.ietf.org/doc/html/draft-ietf-openpgp-pqc).

Since there are two PQC formats for PGP being developed at the moment, I’d think its best to wait a bit to see how the situation evolves.

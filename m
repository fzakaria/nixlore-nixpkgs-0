From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-aitum-multistream: 1.0.7 -> 1.0.10
Date: Wed, 02 Dec 2026 16:21:15 +0000
Message-ID: <596554.r6154784309@nixpkgs.nixlore.dev>
In-Reply-To: <596554@nixpkgs.nixlore.dev>
References: <596554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596554#pullrequestreview-6154784309
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `substituteInPlace` in `prePatch` no longer apply, and it builds fine without it. We should remove it.

The change to finalAttrs should probably be done in a separate commit.

The rest LGTM.

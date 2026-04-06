From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chroma: 2.22.0 -> 2.23.1; Modernize
Date: Mon, 06 Apr 2026 14:15:09 +0000
Message-ID: <507001.c4192716501@nixpkgs.nixlore.dev>
In-Reply-To: <507001@nixpkgs.nixlore.dev>
References: <507001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507001#issuecomment-4192716501
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

36d20b52473d7ec9b90784f25b026e47dc5f0d80 breaks the workflow I use for updating this package. Therefore, I'd request you either drop it or adopt the package from me by removing me from the maintainer list (I don't use it anymore these days anyway).

36d20b52473d7ec9b90784f25b026e47dc5f0d80 also breaks the version screen somewhat, as the upstream binaries due include the commit hash, not the tag (via goreleaser).

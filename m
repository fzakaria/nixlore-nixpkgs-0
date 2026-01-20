From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: enable object determinism by default
Date: Tue, 20 Jan 2026 20:22:32 +0000
Message-ID: <481942.r3684133181@nixpkgs.nixlore.dev>
In-Reply-To: <481942@nixpkgs.nixlore.dev>
References: <481942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481942#pullrequestreview-3684133181
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We should probably refactor the generic builder so that such changes don't cause a rebuild for every Haskell derivation, huh…

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>

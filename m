From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: name the cross compiler by path
Date: Mon, 02 Nov 2026 12:00:56 +0000
Message-ID: <565246.r5736221665@nixpkgs.nixlore.dev>
In-Reply-To: <565246@nixpkgs.nixlore.dev>
References: <565246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565246#pullrequestreview-5736221665
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`cabal(1)` also states that a PATH may be supplied, so this should be okay. Probably helps with weird stuff with cross in other cases as well.

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: remove GHC package database hook
Date: Sun, 02 Aug 2026 09:23:25 +0000
Message-ID: <547777.r4837940598@nixpkgs.nixlore.dev>
In-Reply-To: <547777@nixpkgs.nixlore.dev>
References: <547777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547777#pullrequestreview-4837940598
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The GHC hook was added to the docs 18 years ago in 01da550b5377044605afd717a7c442c802ca5845. The relevant setup-hook script was deactivated in d182df55264c14860f52b496f9ba820240c18a2a and actually removed in 210ba6316e116b57a22c44b5a6abcfc6efafbc11.

TLDR: There is no such setup hook anymore. We should remove that file from the docs.

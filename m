From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Tue, 26 Aug 2025 16:55:40 +0000
Message-ID: <427145.c3224995567@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3224995567
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the "we have to resolve merge conflicts at merge time" problem we could in theory maintain two branches. haskell-updates and haskell-updates-merge. Where haskell-updates is the branch we iterate on and build on hydra and haskell-updates-merge is a merge of staging and haskell-updates where we just maintain the conflict resolutions and we rebase it regularly on haskell-updates …

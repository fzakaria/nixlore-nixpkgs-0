From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.run-nvim: license incorrectly identified as "unfree"
Date: Thu, 07 May 2026 14:52:54 +0000
Message-ID: <517627.c4398208932@nixpkgs.nixlore.dev>
In-Reply-To: <517627@nixpkgs.nixlore.dev>
References: <517627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517627#issuecomment-4398208932
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected with the current updater, as referenced in the original PR. Just create an override PR for any plugins that can't fetch license through GitHub API. I'm on vacation this week without a computer so can't help immediately. Related https://github.com/nix-community/nixvim/issues/4281#issuecomment-4395432583

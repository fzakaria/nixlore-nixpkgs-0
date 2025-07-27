From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opengist: init module
Date: Sun, 27 Jul 2025 04:30:53 +0000
Message-ID: <428674.c3123891343@nixpkgs.nixlore.dev>
In-Reply-To: <428674@nixpkgs.nixlore.dev>
References: <428674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428674#issuecomment-3123891343
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good but opengist requires a database, are we assuming the user will need to set it up on their own? (grep for `createLocally` in nixpkgs codebase to see how other services handle setting up databases)

Do you have a full working nixos config with db setup as well?

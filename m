From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-substrate-interface: 2.2.0 -> 2.2.1
Date: Wed, 15 Jul 2026 11:03:43 +0000
Message-ID: <540161.c4979818206@nixpkgs.nixlore.dev>
In-Reply-To: <540161@nixpkgs.nixlore.dev>
References: <540161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540161#issuecomment-4979818206
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures are unrelated, those broke after a staging-merge, not with this update (i.e. failing at the merge base). Fix for those is in https://github.com/NixOS/nixpkgs/pull/542178.

Can also confirm that said fix + this PR do not conflict, all the above build green with both applied on top of master

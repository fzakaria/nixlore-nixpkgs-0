From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privatebin: 1.7.8 -> 2.0.0
Date: Sat, 02 Aug 2025 22:56:41 +0000
Message-ID: <429227.c3146811611@nixpkgs.nixlore.dev>
In-Reply-To: <429227@nixpkgs.nixlore.dev>
References: <429227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429227#issuecomment-3146811611
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we bump https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/privatebin.nix#L155 to 8.4?

Since this isn't required for the update of privatebin to 2.0.0 (which only needs php 7.4), I would suggest to do this change in a separate PR (perhaps including your `withExtensions` optimization). Is there anything else blocking this PR?

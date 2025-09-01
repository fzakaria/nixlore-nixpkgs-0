From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [Backport release-25.05] bookstack: 24.12.1 -> 25.07.2; nixosTests.bookstack: init; nixos/bookstack: refactor and update
Date: Mon, 01 Sep 2025 12:14:23 +0000
Message-ID: <438927.c3242136590@nixpkgs.nixlore.dev>
In-Reply-To: <438927@nixpkgs.nixlore.dev>
References: <438927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438927#issuecomment-3242136590
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think updating the package is fine, but the module should be kept as is. The package update is also going to be a bit involved (merely cherry picking the commits will not be enough) so you can take a call if you want to do it sans module.

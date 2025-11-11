From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove in-tree usages of nixpkgs.config.allowUnfree
Date: Tue, 11 Nov 2025 14:35:54 +0000
Message-ID: <460384.c3517212831@nixpkgs.nixlore.dev>
In-Reply-To: <460384@nixpkgs.nixlore.dev>
References: <460384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460384#issuecomment-3517212831
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made https://github.com/NixOS/nixpkgs/pull/377365 mainly so the update bot can run the tests, which is reverted here.

@leona-ya  r-ryantm already builds the package itself, despite it being unfree and it gives a command where anyone can download the built package, is that a desired behaviour? If so, it should run NixOS tests with allowing unfree, otherwise it should maybe hide the package download or skip unfree packages altogether.

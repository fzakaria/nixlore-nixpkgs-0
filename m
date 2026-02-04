From: "hideyosh1" <hideyosh1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wine: 10.0->11.0 and wine-staging: 10.20->11.1
Date: Wed, 04 Feb 2026 23:32:41 +0000
Message-ID: <484145.c3850264898@nixpkgs.nixlore.dev>
In-Reply-To: <484145@nixpkgs.nixlore.dev>
References: <484145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484145#issuecomment-3850264898
X-GitHub-Login: hideyosh1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sadly having trouble understanding why eval is still failing on `ghc` of all things...
anyways, i have fixed the remaining packages that depend on wine (`vtfedit`, `yabridge`) and hopefully those work now. my laptop is unfortunately puny and having trouble testing all of these binaries.

also i changed the mainprogram of the wine64packages and winewowpackages to be `wine` as opposed to `wine64`, as they have apparently removed the wine64 binary. still need to test whether this works on all packages affected

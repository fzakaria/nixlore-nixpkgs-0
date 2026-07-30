From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.stringzilla: 4.6.2 -> 5.0.3
Date: Thu, 30 Jul 2026 20:34:52 +0000
Message-ID: <546414.c5135992568@nixpkgs.nixlore.dev>
In-Reply-To: <546414@nixpkgs.nixlore.dev>
References: <546414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546414#issuecomment-5135992568
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we devendor forkunion now?

I have no idea. Since we're not specifying `fetchSubmodules = true` the vendored version is also not being used right now.
I don't feel like packaging forkunion just to try this.

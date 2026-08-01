From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.bittensor: 10.5.0 -> 11.0.1
Date: Sat, 01 Aug 2026 20:25:16 +0000
Message-ID: <546372.c5153266638@nixpkgs.nixlore.dev>
In-Reply-To: <546372@nixpkgs.nixlore.dev>
References: <546372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546372#issuecomment-5153266638
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sourceProvenance`: afaict, there are no binary assets or similar, so this should not be needed.

deps: yes, in part because of the new rust core, but also because they cut down the scope a bit and dropped some features (and users are supposed to migrate away from them, there's no replacement/new package it got moved into)

From: "leonbohn" <leonbohn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python314Packages.paho-mqtt
Date: Fri, 24 Jul 2026 20:47:44 +0000
Message-ID: <542586.c5074251333@nixpkgs.nixlore.dev>
In-Reply-To: <542586@nixpkgs.nixlore.dev>
References: <542586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542586#issuecomment-5074251333
X-GitHub-Login: leonbohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried creating one here https://github.com/NixOS/nixpkgs/pull/545193. There was some interference with the other patch which is applied before, so I had to create a patch manually.
This solves the failing tests for me and I can locally build the package again.

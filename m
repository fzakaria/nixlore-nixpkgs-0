From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.gitea: migrate to runTest
Date: Mon, 24 Aug 2026 16:02:59 +0000
Message-ID: <555609.c5397889572@nixpkgs.nixlore.dev>
In-Reply-To: <555609@nixpkgs.nixlore.dev>
References: <555609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555609#issuecomment-5397889572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reminder that this test exists. I did a PR to clean it up a lot and reduce the amount of parallel VMs it spawns by 3x. Sadly containers do not work with it right now.


https://github.com/NixOS/nixpkgs/pull/556119

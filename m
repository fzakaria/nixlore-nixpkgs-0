From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immichframe: harden and fix tests
Date: Fri, 10 Jul 2026 19:30:18 +0000
Message-ID: <540256.c4938813427@nixpkgs.nixlore.dev>
In-Reply-To: <540256@nixpkgs.nixlore.dev>
References: <540256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540256#issuecomment-4938813427
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, I was getting a timeout on finding the active window. [Looks like it's mostly fine on Hydra too](https://hydra.nixos.org/job/nixos/unstable/nixos.tests.immichframe.x86_64-linux) (those stops happened to other NixOS test runs, though [this one](https://hydra.nixos.org/build/330697304) got caught in a loop)

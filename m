From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.syncthing-folders: avoid IFD
Date: Wed, 01 Apr 2026 12:08:46 +0000
Message-ID: <505674.c4169628636@nixpkgs.nixlore.dev>
In-Reply-To: <505674@nixpkgs.nixlore.dev>
References: <505674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505674#issuecomment-4169628636
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm slightly surprised the IFD didn't trigger some Hydra warnings or errors, but [it looks like Hydra has just been skipping this test](https://hydra.nixos.org/eval/1823987?filter=syncthing).

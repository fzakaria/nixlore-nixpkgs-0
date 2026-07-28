From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiec61850: 1.6.1 -> 1.6.2
Date: Tue, 28 Jul 2026 19:24:51 +0000
Message-ID: <545377.c5108719540@nixpkgs.nixlore.dev>
In-Reply-To: <545377@nixpkgs.nixlore.dev>
References: <545377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545377#issuecomment-5108719540
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure. The last hydra build is marked ["cancelled"](https://hydra.nixos.org/build/339664472#tabs-summary). The previous build from 2026-07-20 was fine. The only user of `libiec61850` within nixpkgs seems to be glpi-agent, which is marked as supported on `aarch64-darwin` and will be broken following this MR.
> 
> I don't have a darwin machine to test so I'll need some support or we'll have to mark it broken on darwin for now.

Next one is OK https://hydra.nixos.org/build/339838377

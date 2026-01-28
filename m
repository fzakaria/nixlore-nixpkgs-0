From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: use allowUnfreePackages where applicable
Date: Wed, 28 Jan 2026 20:05:41 +0000
Message-ID: <484367.c3813630692@nixpkgs.nixlore.dev>
In-Reply-To: <484367@nixpkgs.nixlore.dev>
References: <484367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484367#issuecomment-3813630692
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

staging accumulates changes which rebuild a lot of packages.
Similarly, staging-nixos accumulates changes which rebuild all NixOS tests, since rebuilds of the NixOS tests on the master branch were increasingly causing a lot of load on Hydra.

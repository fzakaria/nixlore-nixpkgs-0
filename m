From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sandhole: init module
Date: Thu, 12 Mar 2026 01:25:34 +0000
Message-ID: <476020.c4043271595@nixpkgs.nixlore.dev>
In-Reply-To: <476020@nixpkgs.nixlore.dev>
References: <476020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476020#issuecomment-4043271595
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it can reverse proxy TCP for any user-specified port >=1024, and without being able to directly modify firewall rules, this seemed like the best compromise. 

Hadoop NodeManager opted for the same solution in its NixOS module: https://github.com/NixOS/nixpkgs/blob/87fd45fc9269db8f7197d27c620606323bbf5efa/nixos/modules/services/cluster/hadoop/yarn.nix#L217-L222

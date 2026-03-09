From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.kicost-digikey-api-v4: init 0.1.3
Date: Mon, 09 Mar 2026 14:52:06 +0000
Message-ID: <497933.c4024345985@nixpkgs.nixlore.dev>
In-Reply-To: <497933@nixpkgs.nixlore.dev>
References: <497933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497933#issuecomment-4024345985
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `kicost` depends on `kicost-digikey-api-v4` and `kicost-digikey-abi-v3`. In my opinion, it doesn't make sense to build `kicost` without these two dependencies being available in `nixpkgs`. https://github.com/hildogjr/KiCost/blob/master/requirements.txt

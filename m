From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: feishin-1.8.0
Date: Mon, 16 Mar 2026 13:51:09 +0000
Message-ID: <500382.c4067814091@nixpkgs.nixlore.dev>
In-Reply-To: <500382@nixpkgs.nixlore.dev>
References: <500382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500382#issuecomment-4067814091
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to a build issue with electron, but it was already fixed in 336fd4210d57fd69e9e7f14af9f54849efde7fe7, which was merged into staging-next a few hours after the commit which the failing Hydra evaluation was using (6c00010f27ec6c043610a1e65733265fda3cea55). So everything should be fine with the next Hydra evaluation.

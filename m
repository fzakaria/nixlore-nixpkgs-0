From: "gabbieblue" <gabbieblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/headscale: Config file is not generated based on settings option
Date: Tue, 15 Sep 2026 12:30:24 +0000
Message-ID: <558017.c5680181263@nixpkgs.nixlore.dev>
In-Reply-To: <558017@nixpkgs.nixlore.dev>
References: <558017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558017#issuecomment-5680181263
X-GitHub-Login: gabbieblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That explains it, I had wrongly assumed that headscale configtest reviewed the currently active config, so I had not been pointing it at the correct file. Thank you for explaining :)
The original issue I was having was with ACL policies not applying but it turned out to be a syntax error in the policy file, which was unclear but that will be fixed by https://github.com/juanfont/headscale/pull/3023
My config now builds and works without issue :)

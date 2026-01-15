From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tarball: generate packages.json in nix
Date: Thu, 15 Jan 2026 08:33:12 +0000
Message-ID: <451424.c3753546266@nixpkgs.nixlore.dev>
In-Reply-To: <451424@nixpkgs.nixlore.dev>
References: <451424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451424#issuecomment-3753546266
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we can do that, but we should somehow make sure that that doesn't stay as a permanent fix.

Also got fixes for some package sets which would fix most of these, but there would still be ~1k packages left that don't have pname after those fixes: #479452 #365953 #479780 #479434

From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Fri, 28 Aug 2026 13:26:39 +0000
Message-ID: <551532.c5453087986@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#issuecomment-5453087986
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried just updating it to 4.18.0, but it did not show. I think we are going to need this PR merged first https://github.com/NixOS/nixpkgs/pull/399775, as we need the sparse stuff for the python-proton-vpn-api-core which now also has Rust apparently and I think that is what is missing for this new feature to work, but I will try working around it.

From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qemu,qemu-python-utils: fix build
Date: Sat, 06 Jun 2026 14:29:24 +0000
Message-ID: <528803.c4639202207@nixpkgs.nixlore.dev>
In-Reply-To: <528803@nixpkgs.nixlore.dev>
References: <528803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528803#issuecomment-4639202207
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qemu-python-utils` failed on Darwin is due to failed to build `fusepy`. This PR is not regression.

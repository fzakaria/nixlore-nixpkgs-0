From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.tensorrt: Init 10.16.1
Date: Tue, 09 Jun 2026 14:12:33 +0000
Message-ID: <528565.c4660651985@nixpkgs.nixlore.dev>
In-Reply-To: <528565@nixpkgs.nixlore.dev>
References: <528565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528565#issuecomment-4660651985
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is fine; I'd hold off on making it the default in this PR (since generally there's a bunch of in-tree consumers which are... fragile).
If you make your TensorRT 11 PR I'd be happy to review it as well :)

From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-scatter: init at 2.1.2
Date: Mon, 25 Aug 2025 23:01:57 +0000
Message-ID: <426378.c3221993114@nixpkgs.nixlore.dev>
In-Reply-To: <426378@nixpkgs.nixlore.dev>
References: <426378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426378#issuecomment-3221993114
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How have you been testing this? It doesn't eval currently because `cudaVersion` isn't present in `cudaPackages`.

Additionally, the joining of the outputs presents as a code smell -- any reason in particular you need to do that? The setup should be able to work without joining them or be patched to avoid joining them.

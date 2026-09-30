From: "kevinpita" <kevinpita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdr: fix build in darwin sandbox
Date: Wed, 30 Sep 2026 16:27:09 +0000
Message-ID: <565882.c5915376045@nixpkgs.nixlore.dev>
In-Reply-To: <565882@nixpkgs.nixlore.dev>
References: <565882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565882#issuecomment-5915376045
X-GitHub-Login: kevinpita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Could you post the evidence here so reviewers can verify it? The usual is running `nixpkgs-review pr 565882 --post-result` on aarch64-darwin, which posts the report straight to the PR. If that is not convenient, the tail of the build log plus the output of `nix config show sandbox` would also work.

Also worth ticking the `nixpkgs-review` box in the description once that is done. Happy to approve after that.

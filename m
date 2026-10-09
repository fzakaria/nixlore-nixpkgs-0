From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: fix pnpmDepsHash mismatch
Date: Fri, 09 Oct 2026 13:44:47 +0000
Message-ID: <572125.c6082168053@nixpkgs.nixlore.dev>
In-Reply-To: <572125@nixpkgs.nixlore.dev>
References: <572125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572125#issuecomment-6082168053
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pnpm now produces different `pnpmDepsHash` between platforms: https://github.com/nicomem/nixpkgs-review-gha/actions/runs/37936774841
-> Need to check the platform and use the correct hash

I'll also check whether the update.sh script can be modified so that it can update both platforms hashes at once (or else it may be forgotten and cause build failures).
~Maybe with `pkgsCross.aarch64-multiplatform`~ -> takes too much time...

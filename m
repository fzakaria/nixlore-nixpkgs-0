From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/pinned: update
Date: Tue, 25 Nov 2025 10:22:35 +0000
Message-ID: <464869.c3574892811@nixpkgs.nixlore.dev>
In-Reply-To: <464869@nixpkgs.nixlore.dev>
References: <464869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464869#issuecomment-3574892811
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, the [performance numbers](https://github.com/NixOS/nixpkgs/actions/runs/19665680223/attempts/1#summary-56323267867) are all over the place, not sure whether that's caused by GitHub right now or by some dependency causing more memory consumption in general - and thus almost every other version to swap heavily. At least Nix 2.32 still has consistent numbers even in that run, so no problem merging this.

From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-replicate: 4.0.0 -> 4.1.0
Date: Sun, 10 May 2026 14:46:40 +0000
Message-ID: <518216.c4415562755@nixpkgs.nixlore.dev>
In-Reply-To: <518216@nixpkgs.nixlore.dev>
References: <518216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518216#issuecomment-4415562755
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce the `singularity` build failure by rebuilding `singularity` on the `master` branch, and `nix why-depends --derivation` shows no depending relation between `singularity` and `zfs-replicate`.

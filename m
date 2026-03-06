From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: fix virt-secret-init-encryption
Date: Fri, 06 Mar 2026 09:53:29 +0000
Message-ID: <496839.c4010730741@nixpkgs.nixlore.dev>
In-Reply-To: <496839@nixpkgs.nixlore.dev>
References: <496839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496839#issuecomment-4010730741
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambiso I think the current test already catches this problem. When I run `nix-build -A nixosTests.libvirtd` on current master it fails bacause of the `virt-secret-init-encryption.service`. Not sure why this wasn't caught in the original PR.

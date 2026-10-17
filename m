From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: ensure the VM Nix store supports `idmap` for nixos-containers
Date: Sat, 17 Oct 2026 22:02:33 +0000
Message-ID: <454484.r5560299842@nixpkgs.nixlore.dev>
In-Reply-To: <454484@nixpkgs.nixlore.dev>
References: <454484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454484#pullrequestreview-5560299842
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Concept looks good to me, with the merge conflict fixed. However, this definitely needs a note somewhere that CT in a VM w/ PrivateUsers implies a read-only store for the host. Maybe in the privateUsers option description?

I don't think this needs a release note given the previous behavior was just broken. I have tested and this does successfully fix the problem :D

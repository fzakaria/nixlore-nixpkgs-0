From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rccl: add rdma-core to runpath
Date: Mon, 07 Dec 2026 14:14:17 +0000
Message-ID: <597498.c7484750098@nixpkgs.nixlore.dev>
In-Reply-To: <597498@nixpkgs.nixlore.dev>
References: <597498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597498#issuecomment-7484750098
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the extra work: You'll want this applied to `pkgs/development/rocm-modules/7/rccl/default.nix` to use the change on master. Doing both /7 /10 is fine, I can pick up the /10 change as part of https://github.com/NixOS/nixpkgs/pull/598757 if you prefer.

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rccl: add rdma-core to runpath
Date: Mon, 07 Dec 2026 16:28:16 +0000
Message-ID: <597498.c7488688137@nixpkgs.nixlore.dev>
In-Reply-To: <597498@nixpkgs.nixlore.dev>
References: <597498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597498#issuecomment-7488688137
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the extra work: You'll want this applied to `pkgs/development/rocm-modules/7/rccl/default.nix` to use the change on master. Doing both /7 /10 is fine, I can pick up the /10 change as part of [#598757](https://github.com/NixOS/nixpkgs/pull/598757) if you prefer.

No worries, thanks! I rebased this and applied the fix only to 7. I'll let you do it for 10 in your PR.

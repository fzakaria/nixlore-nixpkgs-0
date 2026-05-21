From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF-xen: init
Date: Thu, 21 May 2026 15:33:14 +0000
Message-ID: <521333.c4509818783@nixpkgs.nixlore.dev>
In-Reply-To: <521333@nixpkgs.nixlore.dev>
References: <521333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521333#issuecomment-4509818783
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I mentioned briefly on Matrix, the issues listed in the documentation are mostly irrelevant in this situation. I've opened #522690 with a potential implementation for fixing these concerns, but the big issues regarding the use of `overrideAttrs` simply do not apply here. I do not believe that re-thinking our hypervisor back into being broken is an option when the side effects from a single `overrideAttrs` call here are minimal compared to the higher maintenance effort that is the *fully* duplicated code in `OVMF-cloud-hypervisor`.

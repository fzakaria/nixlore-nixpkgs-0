From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inline-snapshot: skip documentation tests
Date: Fri, 11 Sep 2026 04:31:44 +0000
Message-ID: <560020.c5629512778@nixpkgs.nixlore.dev>
In-Reply-To: <560020@nixpkgs.nixlore.dev>
References: <560020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560020#issuecomment-5629512778
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quick note: current unstable is 8ce4ef6cb6f871616146b9fe26d2a5ae594e94fe, and cherry-picking this PR onto that commit [will result in a fixed build](https://hydra.cloud.bsocat.net/job/infra/unstable/packages.x86_64-linux.ceph).[^branch]

[^branch]: That job is currently building Ceph with both this PR, as well as one of the Ceph 20.2.4 PRs patched onto the latest *nixos-unstable*, so if that one keeps building Ceph, then this PR keeps fixing the issue on latest *unstable*.

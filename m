From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtraceevent: 1.8.7 -> 1.9
Date: Thu, 12 Feb 2026 15:00:36 +0000
Message-ID: <489391.r3791555595@nixpkgs.nixlore.dev>
In-Reply-To: <489391@nixpkgs.nixlore.dev>
References: <489391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489391#pullrequestreview-3791555595
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Falling builds on Hydra

| Package                  | x86_64-linux                                                                                | aarch64-linux                                                               |
| ------------------------ | ------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------- |
| blivet-gui               | [hydra](https://hydra.nixos.org/job/nixpkgs/unstable/blivet-gui.x86_64-linux)               | x                                                                           |
| python313Packages.blivet | [hydra](https://hydra.nixos.org/job/nixpkgs/unstable/python313Packages.blivet.x86_64-linux) | x                                                                           |
| python314Packages.blivet | [hydra](https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.blivet.x86_64-linux) | x                                                                           |
| spaceFM                  | [hydra](https://hydra.nixos.org/job/nixpkgs/unstable/spaceFM.x86_64-linux)                  | [hydra](https://hydra.nixos.org/job/nixpkgs/unstable/spaceFM.aarch64-linux) |

Reviewed-by: SkohTV <SkohTV@users.noreply.github.com>

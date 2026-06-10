From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrunfw: 5.3.0 -> 5.5.0, libkrun: 1.17.4 -> 1.18.1, krunvm: 0.2.4 -> 0.2.6
Date: Wed, 10 Jun 2026 07:15:18 +0000
Message-ID: <529866.c4667598514@nixpkgs.nixlore.dev>
In-Reply-To: <529866@nixpkgs.nixlore.dev>
References: <529866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529866#issuecomment-4667598514
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glances` build failure: https://hydra.nixos.org/job/nixpkgs/unstable/glances.aarch64-linux
`snouty` build failure: https://hydra.nixos.org/job/nixpkgs/unstable/snouty.aarch64-linux

both have been occurring before the patch, and the patch also fixes `krunvm` build failure: https://hydra.nixos.org/job/nixpkgs/unstable/krunvm.x86_64-linux

From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 260.4 -> 260.5
Date: Sun, 20 Sep 2026 02:50:13 +0000
Message-ID: <563830.c5747152677@nixpkgs.nixlore.dev>
In-Reply-To: <563830@nixpkgs.nixlore.dev>
References: <563830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563830#issuecomment-5747152677
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests seem to pass the same as before (`systemd-confinement` did fail, which [consistently succeeds on hydra](https://hydra.nixos.org/job/nixos/release-26.05/nixos.tests.systemd-confinement.x86_64-linux/all), but that seems to fail randomly locally before this update too)

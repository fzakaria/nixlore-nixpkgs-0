From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Tue, 04 Aug 2026 10:05:42 +0000
Message-ID: <537215.c5177517242@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5177517242
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Third data point: built this PR at `e0fb7be` (`nix build`, x86_64-linux) and ran it on NixOS 26.05 under GNOME/Wayland with the proprietary NVIDIA driver — the Artifacts page renders and works fine (gallery, filters, opening existing artifacts).

One possibly relevant difference: @diwangs and I both tested on paid accounts, while you mention Claude Free — the blank page may be account-tier-dependent rather than a packaging issue. If it still reproduces for you, the devtools console output would settle it.

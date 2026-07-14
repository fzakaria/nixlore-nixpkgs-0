From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 261 -> 261.1
Date: Tue, 14 Jul 2026 05:51:03 +0000
Message-ID: <540623.c4965818773@nixpkgs.nixlore.dev>
In-Reply-To: <540623@nixpkgs.nixlore.dev>
References: <540623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540623#issuecomment-4965818773
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All `systemd.tests` pass (with #540766) except for `systemd-boot.update`. I thought at first that it could have to do with https://github.com/systemd/systemd/e3e897cf8fe56d5ff48a8cf56fdcfdfc010db0f5, but it passes on v261 and if I'm not mistaken v261 has that commit too. Anyone have any ideas? @JulienMalka?

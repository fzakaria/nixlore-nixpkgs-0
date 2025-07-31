From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Thu, 31 Jul 2025 12:59:01 +0000
Message-ID: <428972.c3139883801@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3139883801
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, regardless of whether the NixOS `uwsm` module is doing anything wrong (and in this instance I *think* it is?), we still shouldn't be creating that bogus blank `autovt@tty1.service` unit. So here's a PR to fix that, which should also fix your use case: https://github.com/NixOS/nixpkgs/pull/429845

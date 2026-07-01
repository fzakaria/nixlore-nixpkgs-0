From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: update via Varlink instead of parsing bootctl status
Date: Wed, 01 Jul 2026 11:57:41 +0000
Message-ID: <537350.c4854377566@nixpkgs.nixlore.dev>
In-Reply-To: <537350@nixpkgs.nixlore.dev>
References: <537350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537350#issuecomment-4854377566
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we do the same varlink thing for the `bootctl install` path as well? Would be great to just get rid of the old way of using `bootctl` altogether. Other than that, this LGTM.

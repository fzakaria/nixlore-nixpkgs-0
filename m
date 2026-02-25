From: "mnixry" <mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hardware.displaylink: fix unknown driver assertion
Date: Wed, 25 Feb 2026 09:09:46 +0000
Message-ID: <491981.c3957836545@nixpkgs.nixlore.dev>
In-Reply-To: <491981@nixpkgs.nixlore.dev>
References: <491981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491981#issuecomment-3957836545
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Just checking in: this PR has been blocking [my NixOS configuration from building](https://github.com/mnixry/nixos-config/actions/runs/22388753184/job/64805182898) for about a week (I’m relying on the `services.xserver.videoDrivers` change).

Do you have an ETA for when this might be ready to merge, or is there anything currently blocking it (reviews, CI failures, design questions) that I could help with?

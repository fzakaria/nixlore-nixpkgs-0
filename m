From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/power-management: run powerUpCommands in service instead of stage2-init.sh and deprecate powerUpCommands
Date: Wed, 04 Mar 2026 20:47:40 +0000
Message-ID: <488429.c4000189680@nixpkgs.nixlore.dev>
In-Reply-To: <488429@nixpkgs.nixlore.dev>
References: <488429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488429#issuecomment-4000189680
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that this might seem like an irritating change, but it was made with a longer-term goal in mind.
We are trying to move away from scripted initrd towards a systemd-based one that avoids using interpreters (see nixos-init). In order to make that possible, we need to reorganise things which will cause some churn, but make nixos a lot better overall.

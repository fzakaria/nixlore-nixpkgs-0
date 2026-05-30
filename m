From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nixseparatedebuginfod2: no listen address was specified with --listen-address and systemd socket activation was not used
Date: Sat, 30 May 2026 11:32:52 +0000
Message-ID: <525775.c4582688630@nixpkgs.nixlore.dev>
In-Reply-To: <525775@nixpkgs.nixlore.dev>
References: <525775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525775#issuecomment-4582688630
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I have checked out nixpkgs 64c08a7 and run the config you provided inside a vm built by nixos-rebuild build-vm and failed to reproduce.

Note that nix-info reports that you are on 26.05 but you report that you are on 26.11. Do you have any overlay?

Can you report the output of `systemctl status nixseparatedebuginfod2.service nixseparatedebuginfod2.socket` and `systemctl cat nixseparatedebuginfod2.service nixseparatedebuginfod2.socket | cat` ?

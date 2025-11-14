From: "mradalbert" <mradalbert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: Failed to install bootloader if /boot/loader/random-seed does not exist
Date: Fri, 14 Nov 2025 20:58:41 +0000
Message-ID: <461676.c3534532994@nixpkgs.nixlore.dev>
In-Reply-To: <461676@nixpkgs.nixlore.dev>
References: <461676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461676#issuecomment-3534532994
X-GitHub-Login: mradalbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just noticed that `bootctl status` exits with code 1 if random-seed file is missing (should have read logs more carefully). Seems to be upstream issue.

EDIT:
Confirmed on systemd 257.10 `bootctl status` exits with code 0

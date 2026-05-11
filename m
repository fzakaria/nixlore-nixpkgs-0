From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: Runtime D3 power management not working
Date: Mon, 11 May 2026 16:50:39 +0000
Message-ID: <518773.c4422839422@nixpkgs.nixlore.dev>
In-Reply-To: <518773@nixpkgs.nixlore.dev>
References: <518773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518773#issuecomment-4422839422
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps take a look at `journalctl -b --unit systemd-udevd.service`; if there was a problem while udev was running then it should be in there

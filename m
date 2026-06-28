From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autoUpgrade: add option for rebooting using kexec
Date: Sun, 28 Jun 2026 21:56:51 +0000
Message-ID: <536384.c4827514951@nixpkgs.nixlore.dev>
In-Reply-To: <536384@nixpkgs.nixlore.dev>
References: <536384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536384#issuecomment-4827514951
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is kexec now working without problems? Last time I tried it all my mount points where broken and I needed to physically hard reset.

it works on my servers, which is where i care the most about it as the firmware takes a few minutes to actually load the kernel. on my desktop the AMD GPU won't come back (still want to try if unloading amdgpu before kexec.target fixes that)

From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add soft-reboot.target and systemd-soft-reboot.service
Date: Thu, 14 May 2026 01:11:14 +0000
Message-ID: <514100.c4446465905@nixpkgs.nixlore.dev>
In-Reply-To: <514100@nixpkgs.nixlore.dev>
References: <514100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514100#issuecomment-4446465905
X-GitHub-Login: DADA30000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The problem is: part of NixOS activation happens in the initrd; but soft-reboot skips the initrd.
> 
> oh. I always used soft-reboot if something goes wrong and I need to restart my machine but not fully repeat the boot process but I guess the usecase with having it reboot into a new generation doesnt work right now.

same, I also don't really use it for generation switching

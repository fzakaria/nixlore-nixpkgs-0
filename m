From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zapzap: crashes when autostarted
Date: Fri, 27 Feb 2026 09:10:34 +0000
Message-ID: <493772.c3971705862@nixpkgs.nixlore.dev>
In-Reply-To: <493772@nixpkgs.nixlore.dev>
References: <493772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493772#issuecomment-3971705862
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a pretty strange behavior.
I created a brand new VM on NixOS 25.11 with Plasma, and the only modifications I have made are adding KeePassXC and zapzap.
When I enable autostart, don't close ZapZap; reboot. This is OK.
If I close ZapZap before rebooting, ZapZap never pops, and I want to see the systemd service.

Do you see any difference between closing ZapZap and not closing it?

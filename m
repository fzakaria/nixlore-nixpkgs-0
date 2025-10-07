From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: set system.autoUpgrade.dates default value to 04:44
Date: Tue, 07 Oct 2025 21:18:59 +0000
Message-ID: <449587.c3378757106@nixpkgs.nixlore.dev>
In-Reply-To: <449587@nixpkgs.nixlore.dev>
References: <449587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449587#issuecomment-3378757106
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just out of interest, if 04:40 is still fine on your opinion, why changing that for everyone then instead of just changing it in your config? 

Do we actually have a collision with 04:40?
Tho I'd argue that collision fixes on OS upgrade level might be something up to the user to fix (depending on other settings we even reboot the system), which might interrupt "near by" timers.

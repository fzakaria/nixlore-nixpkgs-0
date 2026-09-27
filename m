From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hddfancontrol: dynamically build list of drives is broken
Date: Sun, 27 Sep 2026 17:49:35 +0000
Message-ID: <565714.c5858278503@nixpkgs.nixlore.dev>
In-Reply-To: <565714@nixpkgs.nixlore.dev>
References: <565714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565714#issuecomment-5858278503
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmmm yeah. i think hddfancontrol has its own mechanism to resolve the drives if you pass in ata/scsi, so it works for that, but this doesnt work for hddtemp which is relatively 'stupid' and where we are resolving the paths for it using realpath. and (tmk) hddfancontrol still tries to use hddtemp to get the temperatures atm, so having hddtemp work is still necessary

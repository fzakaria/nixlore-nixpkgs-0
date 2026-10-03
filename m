From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use systemdLibs for DNS, VPN and network servers
Date: Sat, 03 Oct 2026 16:19:58 +0000
Message-ID: <569812.r5401466443@nixpkgs.nixlore.dev>
In-Reply-To: <569812@nixpkgs.nixlore.dev>
References: <569812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569812#pullrequestreview-5401466443
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as a `tor` maintainer: we've been meaning to do this for a while, and it looks great, thanks!

we decided to take a glance at the rest of these while we were here, so we `diffoscope`d the outputs before and after this change to see if there were any obvious changes to how systemd was being used and most of these look fine. i can't guarantee that we didn't miss anything in the ELF barf some of these packages give, but anything we didn't comment on below looks good to us. :3

already broken on x86_64-linux so i did not check these: `apt-cacher-ng`, `lokinet`, `openvpn3` via `gdbuspp`, `tqftpserv`

From: "Quincunx271" <Quincunx271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/borgbackup: long-running backups time out, leaving the repo in a bad state
Date: Wed, 22 Jul 2026 04:48:04 +0000
Message-ID: <544395.c5041966261@nixpkgs.nixlore.dev>
In-Reply-To: <544395@nixpkgs.nixlore.dev>
References: <544395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544395#issuecomment-5041966261
X-GitHub-Login: Quincunx271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm basing this off of my own experience, but my memory of the experience from around half a year ago. I ran into timeout issues where systemd was not respecting my longer timeouts, and I tried fiddling with the timeout settings, which didn't work, but then I found that Type=oneshot works. I may be mixing up a few details with other specifics of my setup, however. 

I can note that I mostly run my backups manually via systemctl start. Perhaps that changes some things?

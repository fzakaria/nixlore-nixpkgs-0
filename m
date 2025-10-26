From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [kernel] 6.17.3: using kernel 6.17.3 makes my system gradually slowdown/freeze over time
Date: Sun, 26 Oct 2025 17:29:09 +0000
Message-ID: <455594.c3448716082@nixpkgs.nixlore.dev>
In-Reply-To: <455594@nixpkgs.nixlore.dev>
References: <455594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455594#issuecomment-3448716082
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue has come back, this time after couple hours of using the system and running I don't know which `nh os switch` and suddenly the moment it started applying new derivation the system started heavily lagging, and programs started begin slow while opening/closing  or just generally using them, especially when it comes to doing anything that reads or writes to disk.

Here are the logs of the system while running uploaded to 0x0.st : https://0x0.st/K2If.txt

I will get the shutdown logs also after I reboot the system in a minute or two when it manages to reboot.

NOTE: I updated the system to cachyos kernel version 6.17.4, can try out the 6.17.4 in nixpkgs if it is there.

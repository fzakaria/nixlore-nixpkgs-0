From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireshark: doesn't allow capturing enp3s0 packets
Date: Fri, 12 Jun 2026 13:05:50 +0000
Message-ID: <530923.c4691525971@nixpkgs.nixlore.dev>
In-Reply-To: <530923@nixpkgs.nixlore.dev>
References: <530923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530923#issuecomment-4691525971
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah nvm, the affected wrapper is not for wireshark. 
Tho about the systemPackages, the module also should add wireshark to the systemPackages already https://github.com/NixOS/nixpkgs/blob/49a4bd0573c376468dd7996ddb6f9fa31d8c4d97/nixos/modules/programs/wireshark.nix#L49
So that the menu item then disappeared when you removed the duplicate entry is very strange. 


Just as double check: you did relogin after changing the users groups?

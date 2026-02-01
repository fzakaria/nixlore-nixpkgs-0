From: "derjohn" <derjohn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jameica: Migration Issues with plugin "hibiscus" from 2.10 to 2.12
Date: Sun, 01 Feb 2026 17:23:22 +0000
Message-ID: <469580.c3831488541@nixpkgs.nixlore.dev>
In-Reply-To: <469580@nixpkgs.nixlore.dev>
References: <469580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469580#issuecomment-3831488541
X-GitHub-Login: derjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@malled2002 But whay WTF does the nixos version use a different library version? I mean that happens only with the nixos version. I fear, that the next update revert the driver on the nixos version to the 1.4 version and the manually migrated version won't work then. 
And: Did you use java von the shell like java -cp h2-1.4.200.jar org.h2.tools.Script .... to do the migration? Or is some other tool around?

From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hddfancontrol: dynamically build list of drives is broken
Date: Tue, 22 Sep 2026 17:57:35 +0000
Message-ID: <565714.c5781379925@nixpkgs.nixlore.dev>
In-Reply-To: <565714@nixpkgs.nixlore.dev>
References: <565714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565714#issuecomment-5781379925
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/469112#discussion_r2602125410  caused the regression in the hddtemp module. 
it appears commit 916b3f3bbea4efa5acdbfdc605d62b9eb4dfb2b5 (the last commit?) was ignored. and the change that made the substitutions work was effectively reverted.

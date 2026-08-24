From: "luytan" <luytan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/asusd: restore declarative configs on restart
Date: Mon, 24 Aug 2026 22:21:12 +0000
Message-ID: <548037.c5402252745@nixpkgs.nixlore.dev>
In-Reply-To: <548037@nixpkgs.nixlore.dev>
References: <548037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548037#issuecomment-5402252745
X-GitHub-Login: luytan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If i understood correctly, the current issue is that asusd overwrites the nix declared config AND panic if it cannot open the config in write? 
Wouldn't it be easier to directly fix this in upstream? i recently joined the asus-linux team, i could get this fixed in the next asusctl release

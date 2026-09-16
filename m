From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanager/iwd: Wi-Fi with iwd backend not working after boot, requires manual restart of iwd+NetworkManager
Date: Wed, 16 Sep 2026 14:49:17 +0000
Message-ID: <551427.c5699450733@nixpkgs.nixlore.dev>
In-Reply-To: <551427@nixpkgs.nixlore.dev>
References: <551427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551427#issuecomment-5699450733
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the good work! This has affected my machine since forever.
Archwiki also mentions to disable `iwd.service` and let NetworkManager start it, whereas the current NixOS module enables both. I wonder if that is of any relevance to the race.

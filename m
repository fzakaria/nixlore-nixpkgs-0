From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plexmediaserver: cuda crash bug
Date: Wed, 07 Jan 2026 10:39:49 +0000
Message-ID: <476771.c3718274548@nixpkgs.nixlore.dev>
In-Reply-To: <476771@nixpkgs.nixlore.dev>
References: <476771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476771#issuecomment-3718274548
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if its relevant but i always have the same issue after i update nvidia drivers without restarting the system. 

Usually i can tell it is that by checking ``nvidia-smi``, it outputs ``version mismatch`` in those cases, if so a restart to the system fixes it.

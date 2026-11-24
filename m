From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhythia: init at 0.2.0
Date: Tue, 24 Nov 2026 20:20:27 +0000
Message-ID: <562711.c7143393624@nixpkgs.nixlore.dev>
In-Reply-To: <562711@nixpkgs.nixlore.dev>
References: <562711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562711#issuecomment-7143393624
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did some digging into legacy rhythia and it requires the discord-game-sdk godot addon, which depends on the official discord game sdk, which for linux is only released for `x86_64-linux`, effectively locking the game to that platform unless heavy patching is done to rip out the discord parts, which since the project isn't supported, I don't think is worth the effort - I'll test and add the legacy package to this PR when I'm back home

From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dwarf-fortress: unusable under niri (intel gpu)
Date: Thu, 03 Dec 2026 22:46:57 +0000
Message-ID: <597036.c7394683018@nixpkgs.nixlore.dev>
In-Reply-To: <597036@nixpkgs.nixlore.dev>
References: <597036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597036#issuecomment-7394683018
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try changing [SOUND:YES] to [SOUND:NO] in ~/.local/share/df_linux/prefs/init.txt. Upstream appears to have forgotten to include `songs.bank` which makes the game constantly try to reload it

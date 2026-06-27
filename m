From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Sat, 27 Jun 2026 16:20:17 +0000
Message-ID: <532842.c4819065710@nixpkgs.nixlore.dev>
In-Reply-To: <532842@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#issuecomment-4819065710
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, FYI there's also an official (unfree) desktop UI client based on electron (`lore-desktop`)

I plan to create a separate PR for it soon after this is merged (it ideally needs the liblore.so library tho, can use the bundled one in worst case)

the updater url is here: (it's better than official one on the github readme because that one is not reproducble)
https://releases.lore.org/desktop/updates/stable/latest-linux.yml
(there are both appimage and deb sources)
prob can be done as a quick custom update script

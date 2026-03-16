From: "tomrfitz" <tomrfitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: fix darwin build, add missing platform wheels
Date: Mon, 16 Mar 2026 07:17:48 +0000
Message-ID: <499992.c4065601096@nixpkgs.nixlore.dev>
In-Reply-To: <499992@nixpkgs.nixlore.dev>
References: <499992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499992#issuecomment-4065601096
X-GitHub-Login: tomrfitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amended and pushed again with your suggested change as i understand it. 

test build passed on x86_64-linux and here's `nixpkgs-review` output:
```shell-session
16 packages built:
anki anki.doc anki.lib anki.man ki ki.dist mnemosyne mnemosyne.dist python313Packages.anki-audio python313Packages.anki-audio.dist python313Packages.anki-mac-helper python313Packages.anki-mac-helper.dist python314Packages.anki-audio python314Packages.anki-audio.dist python314Packages.anki-mac-helper python314Packages.anki-mac-helper.dist
```

i haven't worked that in depth before in nixpkgs so that was a fun detour to learn how things work in more detail.

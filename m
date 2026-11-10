From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {tor,mullvad}-browser: 16.0 -> 16.0.1
Date: Tue, 10 Nov 2026 14:37:14 +0000
Message-ID: <586067.c6770163621@nixpkgs.nixlore.dev>
In-Reply-To: <586067@nixpkgs.nixlore.dev>
References: <586067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586067#issuecomment-6770163621
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream is experiencing some bad regressions on android, which i can reproduce: https://gitlab.torproject.org/tpo/applications/tor-browser/-/work_items/45462. no indication that this affects linux yet, and this was fine in my testing, but ill requeue after they test and confirm things are fine on desktop. I'll give it an hour at most so we don't delay the security update for e.g. mullvad users who are certainly unaffected (and if it is a regression I'll split out mullvad and merge that one).

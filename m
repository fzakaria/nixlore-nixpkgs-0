From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {libappindicator,libdbusmenu,libindicator}-gtk2: drop
Date: Tue, 11 Aug 2026 02:19:27 +0000
Message-ID: <551259.c5248276646@nixpkgs.nixlore.dev>
In-Reply-To: <551259@nixpkgs.nixlore.dev>
References: <551259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551259#issuecomment-5248276646
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding libindicator-gtk2 as well just because it's all part of the same family of libraries that seem to all depend on each other. libappindicator-gtk2 was its only reverse dependent. this causes no new rebuilds.

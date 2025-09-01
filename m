From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pihole-ftl: privacylevel - typo in pihole.toml
Date: Mon, 01 Sep 2025 12:54:22 +0000
Message-ID: <439173.c3242264415@nixpkgs.nixlore.dev>
In-Reply-To: <439173@nixpkgs.nixlore.dev>
References: <439173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439173#issuecomment-3242264415
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, found the bug:
`services.pihole-ftl.settings = { misc.privacylevel = 3; }` add `privacylevel` to pihole.toml,
`services.pihole-ftl.privacyLevel = 3;` adds `privacyLevel` to pihole.toml. <-- That is **wrong**.

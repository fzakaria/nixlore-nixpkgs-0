From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: stop adding `x-scheme-handler/clash{,-verge}=clash-verge.desktop` to `~/.config/mimeapps.list` while launching
Date: Wed, 15 Jul 2026 03:29:57 +0000
Message-ID: <539637.c4976579919@nixpkgs.nixlore.dev>
In-Reply-To: <539637@nixpkgs.nixlore.dev>
References: <539637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539637#issuecomment-4976579919
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream added these URL scheme to allow some proxy provider put `clash://` in their website: https://github.com/clash-verge-rev/clash-verge-rev/issues/2487#issuecomment-2567001807.
I don't think upstream would remove this feature or just skip adding when `~/.config/mimeapps.list` is a symlink.

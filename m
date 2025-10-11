From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: automatic certificate renewal fails with outdated .lego files
Date: Sat, 11 Oct 2025 23:30:20 +0000
Message-ID: <448921.c3393732856@nixpkgs.nixlore.dev>
In-Reply-To: <448921@nixpkgs.nixlore.dev>
References: <448921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448921#issuecomment-3393732856
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happened again after a system update, and now deleting `/var/lib/acme/.lego/<domain>` doesn't work for me either.
But deleting the whole `/var/lib/acme/.lego` directory fixed it, can you try that @mikatammi ?
